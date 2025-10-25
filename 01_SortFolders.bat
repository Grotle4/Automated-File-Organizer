@echo off
setlocal enabledelayedexpansion

echo This is a program that will sort all files in the file cleaner directory
set "cleanFolder=C:\Users\light\OneDrive\Documents\Batch Projects\Automated File Organizer\File Cleaner"

for %%f in ("%cleanFolder%\*") do (
    echo Found file: %%~nxf
    
)

endlocal
pause