# Error out if the script runs without administrative privileges
if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Error "This script must be run as an administrator."
    exit 1
}

# This variable sets the ubuntu distribution to install.
$ubuntuDistro = "Ubuntu-24.04"

wsl --install $ubuntuDistro --no-launch
wsl --set-default $ubuntuDistro

