@echo off
setlocal EnableDelayedExpansion

echo Sorting all files in the file cleaner directory (including subfolders) by extension...
set "cleanFolder=C:\Users\light\OneDrive\Documents\Batch Projects\Automated File Organizer\File Cleaner"

:: Loop through all files (recursively)
for /r "%cleanFolder%" %%f in (*) do (
    set "CurrentExt=%%~xf"
    
    :: Skip files with no extension
    if defined CurrentExt (
        set "CurrentExtClean=!CurrentExt:.=!"
        set "targetFolder=%cleanFolder%\!CurrentExtClean!"
        
        :: Create target folder if it doesn’t exist
        if not exist "!targetFolder!" (
            echo Creating folder: "!targetFolder!"
            mkdir "!targetFolder!"
        )

        :: Move file
        echo Moving: "%%~nxf" to "!targetFolder!"
        move "%%f" "!targetFolder!\" >nul
    ) else (
        echo Skipping file with no extension: %%~nxf
    )
)

echo.
echo Sorting complete!
endlocal
pause
