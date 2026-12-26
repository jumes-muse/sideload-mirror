#!/bin/sh
set -e
mkdir -p dist
cp index.html dist/
curl -fL https://github.com/FrizzleM/SideInstaller/releases/download/v2.7.1/SideInstaller.ipa -o dist/SideInstaller.ipa
curl -fL https://github.com/LiveContainer/LiveContainer/releases/download/3.8.0/LiveContainer.ipa -o dist/LiveContainer.ipa
curl -fL https://github.com/nab138/iloader/releases/download/v2.4.7/iloader-windows-x64.exe -o dist/iloader-windows-x64.exe
# res.lcsignx.com is an OpenList site: https://res.lcsignx.com/LCSign.ipa returns its HTML file page, so resolve the signed raw_url via its API first.
LCSIGN_RAW=$(curl -fsSL -X POST https://res.lcsignx.com/api/fs/get -H 'Content-Type: application/json' -d '{"path":"/LCSign.ipa"}' | python3 -c 'import sys,json; print(json.load(sys.stdin)["data"]["raw_url"])')
curl -fL "$LCSIGN_RAW" -o dist/LCSign.ipa
(cd dist && sha256sum SideInstaller.ipa LiveContainer.ipa iloader-windows-x64.exe LCSign.ipa > sha256.txt)
