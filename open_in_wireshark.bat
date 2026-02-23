@echo off
REM Open a PCAP file in Wireshark from the project folder.
REM Uses output.pcap by default; pass a filename to open another capture.

set "PCAP=%~1"
if "%PCAP%"=="" set "PCAP=output.pcap"

REM Wireshark on G: drive
set "WS=G:\Wireshark\Wireshark.exe"
if not exist "%WS%" set "WS=C:\Program Files\Wireshark\Wireshark.exe"
if not exist "%WS%" set "WS=C:\Program Files (x86)\Wireshark\Wireshark.exe"

if not exist "%WS%" (
    echo Wireshark not found. Install from https://www.wireshark.org/download.html
    exit /b 1
)

start "" "%WS%" "%~dp0%PCAP%"
