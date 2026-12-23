"""Validate a versioned official style snapshot from the selected source tree."""
import hashlib
import json
import re

MANIFEST = 'styles/manifest.json'
VERSION = re.compile(r'(0|[1-9][0-9]{0,8})\.(0|[1-9][0-9]{0,8})\.(0|[1-9][0-9]{0,8})\Z')
NAME = re.compile(r'[a-z0-9][a-z0-9-]*\.md\Z')


def style_id(text):
    """Official v2 identity fields use bare top-level scalars (shared with Bash)."""
    lines = text.splitlines()
    if not lines or lines[0] != '---' or '---' not in lines[1:]:
        raise ValueError('Missing style frontmatter.')
    header = lines[1:lines.index('---', 1)]
    ids = [line[3:].strip() for line in header if line.startswith('id:')]
    kinds = [line[5:].strip() for line in header if line.startswith('kind:')]
    if kinds != ['style'] or len(ids) != 1 or not re.fullmatch(r'[a-z][a-z0-9-]*', ids[0]):
        raise ValueError('Invalid style identity.')
    return ids[0]


def library_assets(read, exists, regular):
    """Return immutable bytes; custom content is never an official package asset."""
    if not exists(MANIFEST):
        return []
    if not regular(MANIFEST):
        raise ValueError('Style manifest must be a regular file.')
    try:
        raw = read(MANIFEST)
        manifest = json.loads(raw)
        version, files = manifest['version'], manifest['files']
    except (KeyError, TypeError, ValueError) as exc:
        raise ValueError('Invalid style manifest.') from exc
    if not isinstance(version, str) or not VERSION.fullmatch(version):
        raise ValueError('Invalid style library version.')
    fmt = manifest.get('style-format', 1)
    if type(fmt) is not int or fmt not in (1, 2):
        raise ValueError('Unsupported style format.')
    if not isinstance(files, dict) or (fmt == 1 and 'double.md' not in files):
        raise ValueError('Style manifest must include double.md.')
    ids = set()
    assets = [(MANIFEST, raw.encode('utf-8'), 0o644)]
    for name, digest in sorted(files.items()):
        if not NAME.fullmatch(name) or not isinstance(digest, str) or not re.fullmatch('[a-f0-9]{64}', digest):
            raise ValueError('Invalid style manifest inventory.')
        path = 'styles/' + name
        if not exists(path) or not regular(path):
            raise ValueError(f'Missing or non-regular style: {path}')
        data = read(path).encode('utf-8')
        if not data.strip() or hashlib.sha256(data).hexdigest() != digest:
            raise ValueError(f'Style content/checksum mismatch: {path}')
        if fmt == 2:
            identity = style_id(data.decode('utf-8'))
            if identity in ids:
                raise ValueError(f'Duplicate style ID: {identity}')
            ids.add(identity)
        assets.append((path, data, 0o644))
    if fmt == 2 and 'double' not in ids:
        raise ValueError('Missing default style ID double.')
    return assets
