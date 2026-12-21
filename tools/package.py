"""Assemble Glide Pearl distributions with Python 3.9+ (standard library)."""
import argparse
from copy import copy
import base64
import hashlib
import json
import re
import shutil
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
WIN = ROOT / 'Windows'
MAC = ROOT / 'macOS'
BROWSER = ROOT / 'browser'
FULL = 'Glide-Pearl-6.0.4-Full-x64.zip'
CLASSIC = 'Glide-Pearl-6.0.4-Classic.zip'
MOTION = 'Glide-Pearl-Mac-1.0.0.zip'
CAPE = 'Glide-Pearl.cape'
WIN_DIR = 'Glide Pearl for Windows/'
MAC_DIR = 'Glide Pearl for macOS/'


def browser_files():
    """Keep the same runtime and controls in all three distributions."""
    manifest = json.loads((BROWSER / 'manifest.json').read_text())
    files = {'manifest.json', 'INSTALL.txt', *manifest['icons'].values(),
             manifest['background']['service_worker'], manifest['action']['default_popup'],
             'controls.js', 'pearl.css', 'pearl.js'}
    return {f'Browser/{name}': (BROWSER / name).read_bytes() for name in sorted(files)}


def preview():
    """Render the offline preview from the same cursor images used on the page."""
    roles = {}
    for line in (BROWSER / 'pearl.css').read_text().splitlines():
        rule = re.match(r'\[data-glide-pearl="([a-z-]+)"\]', line)
        if not rule:
            continue
        name = rule[1]
        images = re.findall(r'data:image/png;base64,[A-Za-z0-9+/=]+', line)
        spot = re.search(r'\) (\d+) (\d+), ', line)
        if len(images) != 2 or not spot or name in roles:
            raise ValueError(f'Invalid pointer definition for {name}')
        label = {'col-resize': 'Column divider', 'row-resize': 'Row divider'}.get(
            name, name.replace('-', ' ').capitalize())
        roles[name] = dict(label=label, hotspot=list(map(int, spot.groups())), sources=images)
    if not roles or set(roles) != {p.stem for p in (WIN / 'Theme' / 'Extras').glob('*.cur')}:
        raise ValueError('CSS roles and extra Windows cursors disagree')
    html = (WIN / 'Motion/preview.html.in').read_text()
    html = html.replace('{{roles}}', json.dumps(list(roles.values())))
    for name in ('trail', 'fine', 'pointers'):
        image = (WIN / ('Theme' if name == 'pointers' else 'Motion') / f'{name}.png').read_bytes()
        html = html.replace('{{' + name + '}}', 'data:image/png;base64,' + base64.b64encode(image).decode())
    return html.encode()


def write_files(archive, folder, files):
    for name, data in sorted(files.items()):
        info = ZipInfo(folder + name)
        info.create_system = 3
        info.external_attr = 0o100644 << 16
        archive.writestr(info, data, compress_type=ZIP_DEFLATED, compresslevel=9)


def assemble(inputs, out):
    # Take only the released native binaries. All documentation and loose
    # artwork come from this checkout. Never run code from an input archive.
    out.mkdir(parents=True, exist_ok=True)
    if inputs.resolve() == out.resolve():
        raise ValueError('Use a separate output directory')
    browser = browser_files()
    common = {**browser, 'LICENSE.txt': (ROOT / 'LICENSE').read_bytes(),
              'README.md': (WIN / 'README.md').read_bytes()}
    common.update({f'Extras/{p.name}': p.read_bytes() for p in (WIN / 'Theme' / 'Extras').glob('*.cur')})
    common['Extras/README.txt'] = (WIN / 'Theme/Extras/README.txt').read_bytes()
    scheme = {p.name: p.read_bytes() for p in (WIN / 'Theme').iterdir() if p.suffix in ('.cur', '.ani', '.inf')}
    if len(scheme) != 19:
        raise ValueError('Expected 17 Windows cursors and two INF files')
    with ZipFile(inputs / FULL) as source:
        exe = source.read(next(n for n in (WIN_DIR+'Glide.exe', 'Glide Pearl/Glide.exe') if n in source.namelist()))
    page = preview()
    (out / 'Preview.html').write_bytes(page)
    with ZipFile(out / FULL, 'w') as z:
        write_files(z, WIN_DIR, {**common, 'Glide.exe': exe, 'Preview.html': page})
    with ZipFile(out / CLASSIC, 'w') as z:
        write_files(z, WIN_DIR, {**common, **scheme})

    app = MAC_DIR + 'Glide Pearl Motion.app/'
    shutil.copyfile(MAC / 'Theme' / CAPE, out / CAPE)
    with ZipFile(inputs / MOTION) as source, ZipFile(out / MOTION, 'w') as z:
        old = next(prefix for prefix in (app, 'Glide Pearl for Mac/Glide Pearl Motion.app/')
                   if prefix + 'Contents/MacOS/GlidePearlMotion' in source.namelist())
        if source.read(old + 'Contents/Resources/' + CAPE) != (MAC / 'Theme' / CAPE).read_bytes():
            raise ValueError('Bundled Mac theme differs from the source tree')
        for entry in source.infolist():
            if entry.filename.startswith(old) and '..' not in entry.filename.split('/'):
                target = copy(entry)
                target.filename = app + entry.filename[len(old):]
                z.writestr(target, source.read(entry))
        write_files(z, MAC_DIR, {**browser, 'LICENSE.txt': (ROOT / 'LICENSE').read_bytes(),
                                 CAPE: (MAC / 'Theme' / CAPE).read_bytes(), 'README.md': (MAC / 'README.md').read_bytes()})

    for name, folder in [(FULL, WIN_DIR), (CLASSIC, WIN_DIR), (MOTION, MAC_DIR)]:
        with ZipFile(out / name) as z:
            if z.testzip() or any(z.read(folder + k) != v for k, v in browser.items()):
                raise ValueError(f'Bad archive or inconsistent browser assets in {name}')
            if name == MOTION and not (z.getinfo(app + 'Contents/MacOS/GlidePearlMotion').external_attr >> 16 & 0o111):
                raise ValueError('Missing executable mode on the Mac app')
    sums = [hashlib.sha256((out / name).read_bytes()).hexdigest() + '  ' + name + '\n'
            for name in (FULL, CLASSIC, MOTION, CAPE, 'Preview.html')]
    (out / 'SHA256SUMS.txt').write_bytes(''.join(sums).encode())


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='action', required=True)
    include = commands.add_parser('browser', help='Stage shared files in a desktop build')
    include.add_argument('dest', type=Path)
    bundle = commands.add_parser('bundle', help='Repackage the Windows Full and Mac Motion ZIPs')
    bundle.add_argument('inputs', type=Path)
    bundle.add_argument('dest', type=Path)
    args = parser.parse_args()
    if args.action == 'browser':
        for rel, content in browser_files().items():
            path = args.dest / rel
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(content)
    else:
        assemble(args.inputs, args.dest)
