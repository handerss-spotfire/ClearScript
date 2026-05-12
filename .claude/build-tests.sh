#!/bin/bash
MSBUILD=$("C:/Program Files (x86)/Microsoft Visual Studio/Installer/vswhere.exe" -latest -requires Microsoft.Component.MSBuild -find 'MSBuild\**\Bin\MSBuild.exe')
if [ -z "$MSBUILD" ]; then
    echo "ERROR: MSBuild not found"
    exit 1
fi
"$MSBUILD" NetCore/ClearScriptTest/ClearScriptTest.csproj -p:Configuration=Release -t:Build -v:minimal
