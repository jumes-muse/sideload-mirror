#!/bin/sh
set -e
mkdir -p dist
cp index.html dist/
curl -fL https://github.com/FrizzleM/SideInstaller/releases/download/v2.7.1/SideInstaller.ipa -o dist/SideInstaller.ipa
curl -fL https://github.com/LiveContainer/LiveContainer/releases/download/3.8.0/LiveContainer.ipa -o dist/LiveContainer.ipa
curl -fL https://github.com/nab138/iloader/releases/download/v2.4.7/iloader-windows-x64.exe -o dist/iloader-windows-x64.exe
curl -fL https://res.lcsignx.com/LCSign.ipa -o dist/LCSign.ipa
(cd dist && sha256sum SideInstaller.ipa LiveContainer.ipa iloader-windows-x64.exe LCSign.ipa > sha256.txt)
