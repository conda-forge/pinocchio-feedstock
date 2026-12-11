REM It's important to remove build to avoid uninstalling
REM pinocchio file. This create some strange issues with conda-forge.

rm -rf build
mkdir build
cd build

:: Configure
:: Turn OpenMP OFF because of https://github.com/stack-of-tasks/pinocchio/issues/2440
:: -DBoost_USE_DEBUG_RUNTIME should be removed when jrl-v2 migration is done
cmake ^
    -G Ninja ^
    -DCMAKE_INSTALL_PREFIX=%LIBRARY_PREFIX% ^
    -DCMAKE_BUILD_TYPE=Release ^
    -DPYTHON_SITELIB=%SP_DIR% ^
    -DPYTHON_EXECUTABLE=%PYTHON% ^
    -DBUILD_PYTHON_INTERFACE=ON ^
    -DBUILD_STANDALONE_PYTHON_INTERFACE=ON ^
    -DGENERATE_PYTHON_STUBS=ON ^
    -DBUILD_WITH_COLLISION_SUPPORT=ON ^
    -DBUILD_WITH_CASADI_SUPPORT=ON ^
    -DBUILD_WITH_AUTODIFF_SUPPORT=OFF ^
    -DBUILD_WITH_CODEGEN_SUPPORT=OFF ^
    -DBUILD_WITH_EXTRA_SUPPORT=ON ^
    -DBUILD_WITH_OPENMP_SUPPORT=OFF ^
    -DBUILD_WITH_SDF_SUPPORT=ON ^
    -DBUILD_PYTHON_BINDINGS_WITH_BOOST_MPFR_SUPPORT=OFF ^
    -DBUILD_TESTING=OFF ^
    -DBoost_USE_DEBUG_RUNTIME=OFF ^
    %SRC_DIR%
if errorlevel 1 exit 1

:: Build.
ninja -j%CPU_COUNT%
if errorlevel 1 exit 1

:: Install.
ninja install
if errorlevel 1 exit 1

"%PYTHON%" "%RECIPE_DIR%\install_pin_dist_info.py"
if errorlevel 1 exit 1
