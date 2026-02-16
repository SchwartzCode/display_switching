@echo off
:: PC_Mode.bat - Bind this file to your macro key
:: Sets display to monitor 1 only + switches audio to Headphones

powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0PC_Mode.ps1"
