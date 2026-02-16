@echo off
:: TV_Mode.bat - Bind this file to your macro key
:: Duplicates display + switches audio to Roku 65R4AX

powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0TV_Mode.ps1"
