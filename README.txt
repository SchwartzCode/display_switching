# Display Switching

This repo has some windows scripts to switch between two different display modes:
1. display just on monitor & play audio through headphones
2. duplicate display on monitor & TV, and play audio through TV

Claude notes / how to setup for yourself:
====================================================
  TV_Mode / PC_Mode - Setup Instructions
====================================================

FOLDER CONTENTS
---------------
  TV_Mode.bat       <- Bind this to your "TV" macro key
  TV_Mode.ps1       <- PowerShell logic for TV mode
  PC_Mode.bat       <- Bind this to your "PC" macro key
  PC_Mode.ps1       <- PowerShell logic for PC mode
  setup.bat         <- batch script to install necessary dependencies
  README.txt        <- This file

Keep all files in the same folder. The .bat files launch
the .ps1 scripts automatically.


DISPLAY SWITCHING
-----------------
Display switching uses Windows' built-in DisplaySwitch.exe
and works out of the box — no extra tools needed.

  TV_Mode  -> "Duplicate" (clone to both screens)
  PC_Mode  -> "Only show on 1"


AUDIO SWITCHING (pick ONE of these options)
--------------------------------------------
Windows has no built-in command-line tool for switching
default audio devices, so you need one small free utility.

RECOMMENDED: AudioDeviceCmdlets (PowerShell module)
  1. Open PowerShell as Administrator
  2. Run: Install-Module -Name AudioDeviceCmdlets
  3. Done.

ALTERNATIVE: SoundVolumeView
  1. Download from: https://www.nirsoft.net/utils/sound_volume_view.html
  2. Place SoundVolumeView.exe in the SAME folder as these scripts
  3. Done.



BINDING TO A MACRO KEY
-----------------------
I ended up binding to keyboard keys by making a shortcut to the batch scripts, moving
them to my desktop, and assigning keyboard shortcuts to open those desktop shortcuts.


TROUBLESHOOTING
---------------
- If audio doesn't switch: make sure your chosen utility (nircmd.exe
  or SoundVolumeView.exe) is in the same folder as the scripts.

- If you get a PowerShell execution policy error: right-click the
  .ps1 file -> Properties -> check "Unblock" at the bottom.

- The device names in the scripts must match what Windows shows.
  To verify, open Settings -> System -> Sound and check the exact
  names listed there. Edit the $targetAudio line in the .ps1 files
  if needed.

  TV_Mode.ps1  line 4:  $targetAudio = "Roku 65R4AX"
  PC_Mode.ps1  line 4:  $targetAudio = "Headphones"
