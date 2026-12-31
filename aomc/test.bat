@echo off
setlocal enabledelayedexpansion

set passed=0
set failed=0

echo ------------------ 
echo ^| POSITIVE TESTS ^|
echo ------------------ 
for %%f in (tests\tst_pos*.hex) do (
  tml "%%f" NUL >nul 2>nul
  set res=!errorlevel!
  if !res! equ 0 (
    set /a passed+=1
    echo %%f PASSED
  ) else (
    set /a failed+=1
    echo %%f FAILED with code: !res!
  )
)

echo ------------------ 
echo ^| NEGATIVE TESTS ^|
echo ------------------ 
for %%f in (tests\tst_neg*.hex) do (
  tml "%%f" NUL >nul 2>nul
  set res=!errorlevel!
  if !res! equ 5 (
    set /a passed+=1
    echo %%f PASSED
  ) else (
    set /a failed+=1
    echo %%f FAILED with code: !res!
  )
)
echo ~~~~~~~~~~~~~~~~~~~~~~~~~~
echo ^| %passed% PASSED - %failed% FAILED ^|
