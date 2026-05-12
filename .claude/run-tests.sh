#!/bin/bash
FILTER="$1"
if [ -z "$FILTER" ]; then
    dotnet test NetCore/ClearScriptTest/ClearScriptTest.csproj -c Release --no-build
else
    dotnet test NetCore/ClearScriptTest/ClearScriptTest.csproj -c Release --no-build --filter "FullyQualifiedName~$FILTER"
fi
