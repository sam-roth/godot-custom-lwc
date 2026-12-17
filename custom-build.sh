#!/bin/bash
set -eu

echo '================================================================================'
echo 'SCONS BUILD'
echo '================================================================================'
scons platform=linuxbsd module_mono_enabled=yes precision=double


echo '================================================================================'
echo 'GLUE GENERATION'
echo '================================================================================'
./bin/godot.linuxbsd.editor.double.x86_64.mono --headless --generate-mono-glue modules/mono/glue


echo '================================================================================'
echo '.NET ASSEMBLY BUILD'
echo '================================================================================'
./modules/mono/build_scripts/build_assemblies.py --godot-output-dir=./bin --push-nupkgs-local ~/MyLocalNugetSource --precision=double
