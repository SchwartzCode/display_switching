# PC_Mode.ps1
# Sets display to "Only show on 1" + switches audio to Headphones
# Uses SetDisplayConfig Win32 API (reliable on Windows 10/11)

# ── Display: Internal only via Win32 API ─────────────────────────────────────
Add-Type @"
using System;
using System.Runtime.InteropServices;

public class DisplayHelper {
    [Flags]
    public enum SDC : uint {
        SDC_TOPOLOGY_INTERNAL = 0x00000001,
        SDC_TOPOLOGY_CLONE    = 0x00000002,
        SDC_TOPOLOGY_EXTEND   = 0x00000004,
        SDC_TOPOLOGY_EXTERNAL = 0x00000008,
        SDC_APPLY             = 0x00000080
    }

    [DllImport("user32.dll")]
    public static extern int SetDisplayConfig(
        uint numPathArrayElements,
        IntPtr pathArray,
        uint numModeInfoArrayElements,
        IntPtr modeInfoArray,
        SDC flags
    );

    public static int Clone() {
        return SetDisplayConfig(0, IntPtr.Zero, 0, IntPtr.Zero,
            SDC.SDC_TOPOLOGY_CLONE | SDC.SDC_APPLY);
    }

    public static int Internal() {
        return SetDisplayConfig(0, IntPtr.Zero, 0, IntPtr.Zero,
            SDC.SDC_TOPOLOGY_INTERNAL | SDC.SDC_APPLY);
    }
}
"@

$result = [DisplayHelper]::Internal()
if ($result -eq 0) {
    Write-Host "Display set to: PC screen only"
} else {
    Write-Warning "Display switch returned code $result (non-zero may indicate an issue)"
}

# ── Audio: Switch to Headphones ───────────────────────────────────────────────
$targetAudio = "Headphones"
$audioSet = $false

# Method 1: AudioDeviceCmdlets PowerShell module
if (Get-Module -ListAvailable -Name AudioDeviceCmdlets -ErrorAction SilentlyContinue) {
    Import-Module AudioDeviceCmdlets -ErrorAction SilentlyContinue
    $device = Get-AudioDevice -List 2>$null | Where-Object { $_.Name -like "*$targetAudio*" -and $_.Type -eq "Playback" } | Select-Object -First 1
    if ($device) {
        Set-AudioDevice -ID $device.ID | Out-Null
        $audioSet = $true
        Write-Host "Audio set to: $($device.Name)"
    }
}

# Method 2: nircmd.exe (place in same folder as this script)
if (-not $audioSet) {
    $nircmd = Join-Path $PSScriptRoot "nircmd.exe"
    if (Test-Path $nircmd) {
        # Set all three roles: Default (0), Multimedia (1), Communications (2)
        & $nircmd setdefaultsounddevice "$targetAudio" 0
        & $nircmd setdefaultsounddevice "$targetAudio" 1
        & $nircmd setdefaultsounddevice "$targetAudio" 2
        $audioSet = $true
        Write-Host "Audio set to: $targetAudio (via nircmd)"
    }
}

# Method 3: SoundVolumeView.exe (place in same folder as this script)
if (-not $audioSet) {
    $svv = Join-Path $PSScriptRoot "SoundVolumeView.exe"
    if (Test-Path $svv) {
        & $svv /SetDefault "$targetAudio" all
        $audioSet = $true
        Write-Host "Audio set to: $targetAudio (via SoundVolumeView)"
    }
}

if (-not $audioSet) {
    Write-Warning "Audio not switched. Install AudioDeviceCmdlets or place nircmd.exe in the script folder."
    Write-Warning "Run in admin PowerShell: Install-Module AudioDeviceCmdlets"
}

Write-Host "PC Mode activated."