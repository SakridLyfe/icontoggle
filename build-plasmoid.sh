#!/usr/bin/env bash
# Build dist/icontoggle-<version>.plasmoid (the KDE Store upload) from package/.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
python3 - <<'EOF'
import json, os, zipfile
ver = json.load(open('package/metadata.json'))['KPlugin']['Version']
os.makedirs('dist', exist_ok=True)
out = f'dist/icontoggle-{ver}.plasmoid'
with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
    for root, _, files in os.walk('package'):
        for f in sorted(files):
            full = os.path.join(root, f)
            z.write(full, os.path.relpath(full, 'package'))
print(out)
EOF
