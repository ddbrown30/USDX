@echo off
REM Builds UltraStar Deluxe with MSYS2 (UCRT64). Put this in the root
REM of your USDX checkout. Builds and installs the DLLs (slow the first
REM time only), then runs autogen.sh, configure and make.
REM
REM If MSYS2 is not in C:\msys64, set MSYS2_ROOT to its folder.

setlocal

if not defined MSYS2_ROOT set "MSYS2_ROOT=C:\msys64"
set "BASH=%MSYS2_ROOT%\usr\bin\bash.exe"

if not exist "%BASH%" (
    echo Could not find "%BASH%".
    echo Set MSYS2_ROOT to your MSYS2 folder and try again.
    pause
    exit /b 1
)

REM pushd rather than cd, so a network path also works.
pushd "%~dp0" || (
    echo Could not open "%~dp0".
    pause
    exit /b 1
)

REM Use the UCRT64 environment and stay in this folder.
set "MSYSTEM=UCRT64"
set "CHERE_INVOKING=1"

REM Keep MSYS2 tools ahead of the older copies that ship with FPC, and
REM add FPC 3.2.2 at the end. Change these paths if FPC moves.
"%BASH%" -lc "export PATH=/ucrt64/bin:/usr/local/bin:/usr/bin:$PATH:/c/FPC/3.2.2/bin/i386-win32 FPCCFG=/c/FPC/3.2.2/bin/i386-win32/fpc.cfg FPCDIR=/c/FPC/3.2.2 && make -C dists/windows install && ./autogen.sh && ./configure && make"
set "RESULT=%errorlevel%"

popd

echo.
if "%RESULT%"=="0" (
    echo Build succeeded: game\ultrastardx.exe
) else (
    echo Build failed. See the output above.
)
pause
exit /b %RESULT%
