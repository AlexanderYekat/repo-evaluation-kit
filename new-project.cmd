@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "KIT=%~dp0.agents\skills\repo-evaluation\scripts\kit.py"
if not exist "%KIT%" (
  echo ERROR: kit.py not found: "%KIT%" 1>&2
  exit /b 1
)
if "%~1"=="" (
  echo Usage: new-project.cmd project-name
  echo Creates C:\MyProjects\project-name
  echo Then open that folder and write the goal and repository links in chat.
  exit /b 1
)
set "CHECK=import sys; sys.exit(sys.version_info < (3, 10))"
set "RUNNER=py -3"
%RUNNER% -c "%CHECK%" >nul 2>&1
if not errorlevel 1 goto run
set "RUNNER=python"
%RUNNER% -c "%CHECK%" >nul 2>&1
if errorlevel 1 (
  echo ERROR: Python 3.10 or newer is required. 1>&2
  exit /b 1
)

:run
%RUNNER% "%KIT%" new-project %*
exit /b %ERRORLEVEL%
