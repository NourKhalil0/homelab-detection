# Homelab Detection Engineering

A hands-on detection engineering lab where I simulate real attack techniques and build detections mapped to MITRE ATT&CK. Set up at home using free/open-source tools.

## Lab Architecture

![Lab Architecture](docs/architecture.svg)

## What I Did

I set this up to actually understand what attacks look like at the log level, not just read about them. Used Atomic Red Team to run specific techniques and then tried to write Wazuh rules that would catch them. Some worked first try, some took a lot of tuning to avoid false positives.

| MITRE ID | Technique | Tool | Status |
|----------|-----------|------|--------|
| T1059.001 | PowerShell execution | Atomic Red Team | Detected |
| T1059.003 | Windows Command Shell | Atomic Red Team | Detected |
| T1110.001 | Password Spraying | Custom script | Detected |
| T1078 | Valid Accounts | Manual | Detected |
| T1003.001 | LSASS Memory Dump | Atomic Red Team | Detected |
| T1055 | Process Injection | Atomic Red Team | Partial |
| T1053.005 | Scheduled Task | Atomic Red Team | Detected |

## Project Structure

```
homelab-detection/
  README.md
  docs/
    lab-setup.md        - how I set everything up
    wazuh-config.md     - custom Wazuh rules I wrote
    architecture.svg    - lab architecture diagram
  detections/
    sigma/              - Sigma rules for each technique
    kql/                - KQL queries for Sentinel (bonus)
  scripts/
    atomic-runner.ps1   - script to run all tests in sequence
  screenshots/          - evidence of alerts firing
```

## Setup Overview

- VirtualBox for all VMs
- Wazuh (open source SIEM) for log collection and alerting
- Sysmon with SwiftOnSecurity config on the Windows VM
- Atomic Red Team on the Windows VM for simulating attacks
- Custom detection rules written in Wazuh XML format

Full setup steps in [docs/lab-setup.md](docs/lab-setup.md).

## Key Takeaways

PowerShell was involved in basically everything. Sysmon Event ID 1 (process creation) is where you catch most of it. LSASS dumps are actually pretty reliable to detect with Event ID 10 (process access) once you filter out the noise from Windows Defender and other legit tools. Password spraying is obvious in hindsight — a flood of 4625s from one IP is hard to miss, but the sub-status code matters if you want to separate wrong password from wrong username.

## Tools

- Wazuh - https://wazuh.com
- Sysmon - https://learn.microsoft.com/en-us/sysinternals/downloads/sysmon
- Atomic Red Team - https://github.com/redcanaryco/atomic-red-team
- MITRE ATT&CK - https://attack.mitre.org
- Sigma - https://github.com/SigmaHQ/sigma
