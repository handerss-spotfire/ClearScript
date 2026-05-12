#!/bin/bash
MSBUILD=$("C:/Program Files (x86)/Microsoft Visual Studio/Installer/vswhere.exe" -latest -requires Microsoft.Component.MSBuild -find 'MSBuild\**\Bin\MSBuild.exe')
if [ -z "$MSBUILD" ]; then
    echo "ERROR: MSBuild not found"
    exit 1
fi
"$MSBUILD" ClearScriptV8/win-x64/ClearScriptV8.win-x64.vcxproj -p:Configuration=Release -p:Platform=x64 "-p:SolutionDir=D:\repos\ClearScript\\" -t:Rebuild -v:minimal
