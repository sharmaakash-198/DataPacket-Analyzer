@echo off
REM Packet Analyzer - Build and Run (Windows)
REM Uses MinGW g++ from C:\mingw64\bin

set MINGW=C:\mingw64\bin
set SRC=src
set INC=include

echo Building simple version (dpi_simple.exe)...
"%MINGW%\g++.exe" -std=c++17 -O2 -I %INC% -o dpi_simple.exe ^
    %SRC%/main_working.cpp ^
    %SRC%/pcap_reader.cpp ^
    %SRC%/packet_parser.cpp ^
    %SRC%/sni_extractor.cpp ^
    %SRC%/types.cpp

if errorlevel 1 (
    echo Build failed.
    exit /b 1
)
echo Build OK.

REM Create test PCAP if it doesn't exist
if not exist test_dpi.pcap (
    echo Creating test_dpi.pcap...
    python generate_test_pcap.py
    if errorlevel 1 (
        echo Could not run generate_test_pcap.py. Install Python or provide your own .pcap file.
    )
)

if exist test_dpi.pcap (
    echo Running: dpi_simple.exe test_dpi.pcap output.pcap
    dpi_simple.exe test_dpi.pcap output.pcap
) else (
    echo No test_dpi.pcap found. Run: dpi_simple.exe YOUR_INPUT.pcap output.pcap
)
