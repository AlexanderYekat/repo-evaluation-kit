@echo off
setlocal EnableExtensions DisableDelayedExpansion
if "%~1"=="" (
  echo Usage: new-project.cmd project-name
  echo Creates C:\MyProjects\project-name
  echo Then open that folder and write the goal and repository links in chat.
  exit /b 1
)
"%~dp0scripts\run-kit.cmd" new-project %*
