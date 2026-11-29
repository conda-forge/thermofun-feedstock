rem ThermoFun always needs autodiff. Where autodiff has no conda package (python 3.15), the recipe gives its source in
rem autodiff-src; CMake then builds and installs it with ThermoFun, without downloading.
set AUTODIFF_SOURCE=
if exist "%SRC_DIR%\autodiff-src" set AUTODIFF_SOURCE=-DFETCHCONTENT_SOURCE_DIR_AUTODIFF="%SRC_DIR%\autodiff-src" -DFETCHCONTENT_FULLY_DISCONNECTED=ON
echo autodiff source: %AUTODIFF_SOURCE%

mkdir build
cd build

cmake -G Ninja ^
      -DTHERMOFUN_PYTHON_INSTALL_PREFIX="%PREFIX%" ^
      -DCMAKE_BUILD_TYPE=Release ^
      -DCMAKE_INSTALL_PREFIX:PATH="%LIBRARY_PREFIX%" ^
      -DCMAKE_INCLUDE_PATH:PATH="%LIBRARY_INC%" ^
      -DPython_EXECUTABLE="%PYTHON%" ^
      -DPython_INCLUDE_DIR="%PYTHON_INCLUDE%" ^
      -DPython_LIBRARY="%PYTHON_LIB%" ^
      %AUTODIFF_SOURCE% ^
      ..

if errorlevel 1 exit /b 1
ninja install
if errorlevel 1 exit /b 1
