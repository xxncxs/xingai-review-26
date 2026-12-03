@echo off
rem ============================================================
rem  clear.bat  -  remove LaTeX intermediate files
rem  usage :  clear.bat       delete them
rem           clear.bat -n    dry run, only list what matches
rem  keeps :  *.tex *.pdf *.bib *.cls *.md  figure\  image\
rem           *.bbl  (uncomment the last block if you want it gone)
rem ============================================================
setlocal enabledelayedexpansion
cd /d "%~dp0"

set "DRY=0"
if /i "%~1"=="-n"         set "DRY=1"
if /i "%~1"=="--dry-run"  set "DRY=1"
if /i "%~1"=="/n"         set "DRY=1"

set "EXTS=aux log bcf blg out toc fls fdb_latexmk xdv nav snm vrb idx ind ilg lof lot glo gls glg ist acn acr alg loa thm cpt run.xml synctex.gz synctex"

set /a COUNT=0

for %%x in (%EXTS%) do (
    for /f "delims=" %%f in ('dir /b /a-d "*.%%x" 2^>nul') do (
        set /a COUNT+=1
        if "!DRY!"=="1" (
            echo   matched: %%f
        ) else (
            del /f /q "%%f" >nul 2>&1
            echo   deleted: %%f
        )
    )
)

echo.
if "!DRY!"=="1" (
    echo Dry run: !COUNT! file^(s^) matched, nothing was removed.
    echo Drop the -n argument to actually delete them.
) else if !COUNT!==0 (
    echo Nothing to clean, the folder is already tidy.
) else (
    echo Done. !COUNT! intermediate file^(s^) removed.
)

rem ---- optional: also drop the generated bibliography ----
rem for /f "delims=" %%f in ('dir /b /a-d "*.bbl" 2^>nul') do del /f /q "%%f"
rem echo removed generated .bbl

endlocal
exit /b 0
