@echo off
setlocal
pushd "%~dp0" || exit /b 1

if not exist "core\Cargo.toml" goto missing
if not exist "osd\go.mod" goto missing

echo Building core...
cargo build --release --manifest-path core\Cargo.toml --target-dir core\target || goto failed

echo Building osd...
set "CGO_ENABLED=1"
go -C osd build -buildmode=c-shared -ldflags="-s -w" -o build\osd.dll || goto failed

move /Y "core\target\release\gamma_setter_core.dll" "windows\core.dll" || goto failed
move /Y "osd\build\osd.dll" "windows\osd.dll" || goto failed
popd
exit /b 0

:missing
echo Missing submodules. Run git submodule update --init --recursive first. 1>&2
:failed
popd
exit /b 1
