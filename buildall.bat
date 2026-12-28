@ECHO OFF
REM Build everything

ECHO "Building everything..."


PUSHD engine 
REM (push directry) instructs to switch to directry named engine
CALL build.bat
POPD
REM (pop out of the directory)
IF %ERRORLEVEL% NEQ 0 (echo Error:%ERRORLEVEL% && exit)
REM if anything other than 0 is returned then we want to show an error and terminate the process right there

PUSHD testbed
CALL build.bat
POPD
IF %ERRORLEVEL% NEQ 0 (echo Error:%ERRORLEVEL% && exit)

ECHO "All assemblies built successfully"