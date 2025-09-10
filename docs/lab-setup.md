# Lab Setup Guide

## 1. Wazuh Installation

```bash
curl -sO https://packages.wazuh.com/4.7/wazuh-install.sh
sudo bash ./wazuh-install.sh -a
```

Access dashboard at `https://<your-ip>:443`

## 2. Sysmon on Windows VM

Download SwiftOnSecurity config and install:
```powershell
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/SwiftOnSecurity/sysmon-config/master/sysmonconfig-export.xml" -OutFile sysmonconfig.xml
.\Sysmon64.exe -accepteula -i sysmonconfig.xml
```

## 3. Connect Windows VM to Wazuh

Install Wazuh agent on Windows VM and point it to Wazuh manager IP.

## 4. Atomic Red Team Setup (on Windows VM)

```powershell
IEX (IWR 'https://raw.githubusercontent.com/redcanaryco/invoke-atomicredteam/master/install-atomicredteam.ps1' -UseBasicParsing)
Install-AtomicRedTeam -getAtomics
```

## 5. Run a Test Attack

```powershell
# Simulate T1059.001 - PowerShell execution
Invoke-AtomicTest T1059.001 -TestNumbers 1
```

Check Wazuh dashboard for alerts.
