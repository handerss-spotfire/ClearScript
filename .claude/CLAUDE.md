# ClearScript

.NET library for embedding scripting engines (V8, JScript, VBScript).

## Prerequisites

- Visual Studio 2022+ (ClangCL toolset)
- Windows 11 SDK (10.0.26100.0+) with **Debugging Tools for Windows**
- .NET SDK (multi-target: netcoreapp3.1 through net10.0)

## Build

### 1. Build V8 engine (first time / after V8 version change)

From a **VS Developer Command Prompt**:

```
V8Update.cmd            # download + build (all architectures, Release)
V8Update.cmd /n         # rebuild without re-downloading
V8Update.cmd /n debug   # rebuild in Debug mode
```

This downloads V8 source (~1.3 GB), applies ClearScript patches from `V8/*.txt`, and builds `v8_monolith.lib` for x86/x64/arm64. Takes 30-60+ minutes.

### 2. Build native library (ClearScriptV8)

When building a single vcxproj outside the solution, pass `SolutionDir`:

```
msbuild ClearScriptV8\win-x64\ClearScriptV8.win-x64.vcxproj /p:Configuration=Release /p:Platform=x64 /p:SolutionDir=D:\repos\ClearScript\
```

Output: `bin\Release\ClearScriptV8.win-x64.dll`

### 3. Build managed projects + tests

Use VS MSBuild (not `dotnet build`) because the test project has COM references:

```
msbuild NetCore\ClearScriptTest\ClearScriptTest.csproj /p:Configuration=Release /t:Build
```

## Test

```
dotnet test NetCore\ClearScriptTest\ClearScriptTest.csproj -c Release --no-build
dotnet test NetCore\ClearScriptTest\ClearScriptTest.csproj -c Release --no-build --filter "FullyQualifiedName~V8ScriptEngine_MaxRuntimeStackUsage"
```

Test framework: MSTest. Test source: `ClearScriptTest/`.

## Architecture

- `ClearScript/` - managed C# library (ScriptEngine, V8Runtime, V8ScriptEngine)
- `ClearScriptV8/` - native C++ library wrapping V8 (V8IsolateImpl, V8ContextImpl)
- `ClearScriptTest/` - test source files (shared across NetCore/NetFramework projects)
- `NetCore/` - .NET Core project files (.csproj)
- Platform-specific C++ uses `Foo.Windows.cpp` / `Foo.Unix.cpp` pattern (e.g. HighResolutionClock)
- `CommonPlatform.h` uses `_MSC_VER` for Windows, `__clang__` for Unix
