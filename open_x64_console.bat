@echo off
set "VSPATH=C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"

if exist "%VSPATH%" (
    start "" cmd /k " "%VSPATH%" && cd /d "%cd%" "
) else (
    echo Error: Visual Studio 2022 Community vcvars64.bat not found.
    echo Please check your installation path.
    pause
)
