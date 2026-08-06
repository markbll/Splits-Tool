========================================
LARGE FILE ZIP & TRANSFER TOOL
========================================

This package contains tools for efficiently zipping and transferring large files.

FILES INCLUDED:
---------------
1. Split-Zip-GUI.ps1 - Main PowerShell GUI script
2. Fix-PowerShell-Permissions.bat - Sets up PowerShell to run scripts
3. README.txt - This file

SETUP INSTRUCTIONS:
-------------------
1. FIRST TIME SETUP:
   - Right-click "Fix-PowerShell-Permissions.bat"
   - Select "Run as Administrator"
   - Click "Yes" on the UAC prompt
   - Wait for success message

2. INSTALL 7-ZIP:
   - Download from: https://www.7-zip.org/download.html
   - Install to default location (C:\Program Files\7-Zip\)

3. RUN THE TOOL:
   - Right-click "Split-Zip-GUI.ps1"
   - Select "Run with PowerShell"
   - OR open PowerShell and run: .\Split-Zip-GUI.ps1

USAGE:
------
1. Enter a base name for your archive (e.g., "ProjectBackup")
2. Select the Source folder (contains files to zip)
3. Select the Temp folder (FAST local drive recommended - SSD)
4. Select the Final Destination (network share, NAS, etc.)
5. Click "Start Process"

The tool will:
- Create split ZIP files (250MB each) with NO compression
- Name them as: YourName.001, YourName.002, etc.
- Copy them to the destination using Robocopy
- Ask if you want to delete temp files

REQUIREMENTS:
-------------
- Windows 10/11 or Windows Server
- 7-Zip installed
- PowerShell 5.1 or later
- Administrator rights (for first-time setup)

SPEED TIPS:
-----------
- Use an NVMe SSD for the Temp folder
- Ensure source files are on a fast drive
- For network transfers, use wired Ethernet (not WiFi)

TROUBLESHOOTING:
----------------
Q: "7-Zip is not installed" error?
A: Install 7-Zip from https://www.7-zip.org/download.html

Q: PowerShell script won't run?
A: Run Fix-PowerShell-Permissions.bat as Administrator

Q: Transfer is slow?
A: Ensure Temp folder is on your fastest drive (NVMe SSD)

Q: Robocopy failed?
A: Check that destination folder exists and you have write permissions

========================================
