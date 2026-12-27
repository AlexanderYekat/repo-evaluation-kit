@echo off
setlocal EnableExtensions DisableDelayedExpansion
if "%~1"=="" (
  echo Usage: update-project.cmd project-name [--apply] [--undo]
  echo Preview only unless --apply is specified.
  exit /b 1
)
"%~dp0scripts\run-kit.cmd" update-project %*
