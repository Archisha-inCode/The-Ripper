REM Build script for the testbed

@ECHO OFF
Setlocal EnableDelayedExpansion

REM Get a list of all the .c files
SET xFilenames=
FOR /R %%f in (*.C) do (
    SEREM Build script for the engine
@ECHO OFF
Setlocal EnableDelayedExpansion

REM Get a list of all the .c files
SET xFilenames=
FOR /R %%f in (*.C) do (
    SET cFilenames=!cFilenames! %%f
)

REM echo "FIles:" %cFilenames%

SET assembly=engine
SET compilerFlags=-g -shared -Wvarargs -Wall -Werror
REM -Wall -Werror
SET includeFlags=-Isrc -I%VULKAN_SDK/Include
SET linkerFlags=-luser32 -lvulkan-1 -L%VULKAN_SDK%/Lib
SET defines=-D_DEBUG -DKEXPORT -D_CRT_SECURE_NO_WARNINGS

ECHO "Building %assembly%%..."
gcc %cFilenames% %compilerFlags% -o ../bin/%assembly%.dll %defines% %includeFlags% %linkerFlags%T cFilenames=!cFilenames! %%f
)

REM echo "FIles:" %cFilenames%

SET assembly=testbed
SET compilerFlags=-g
REM -Wall -Werror
SET includeFlags=-Isrc -I../engine/src/
SET linkerFlags=-L../bin/ -lengine.lib
SET defines=-D_DEBUG -DKIMPORT

ECHO "Building %assembly%%..."
gcc %cFilenames% %compilerFlags% -o ../bin/%assembly%.exe %defines% %includeFlags% %linkerFlags%