# Linux Support Playbook

This repository documents practical Linux troubleshooting workflows, diagnostic habits, and support-oriented scripts based on real-world system issues.

The goal is to demonstrate structured technical support thinking for common Linux problems involving boot recovery, storage, logs, drivers, and application compatibility.

## Audience

This project is aimed at:

- Technical Support Engineers
- Helpdesk and desktop support professionals
- Junior Linux administrators
- Anyone building better troubleshooting habits

## What This Repo Covers

- Boot and recovery troubleshooting
- Disk, filesystem, and mount issues
- System log investigation
- Basic hardware and driver diagnostics
- Compatibility troubleshooting for Linux applications and games
- Reusable support scripts for collecting system information

## Repository Structure

- `docs/` step-by-step troubleshooting guides
- `scripts/` lightweight helper scripts
- `examples/` sanitized example outputs for common tools
- `assets/` screenshots and visual aids

## Featured Guides

- [Boot Recovery](docs/boot-recovery.md)
- [Disk Troubleshooting](docs/disk-troubleshooting.md)
- [System Logs and Diagnostics](docs/system-logs-and-diagnostics.md)
- [GPU Driver Issues](docs/gpu-driver-issues.md)
- [Proton Troubleshooting](docs/proton-troubleshooting.md)
- [Storage Management](docs/storage-management.md)

## Tools Used

- `journalctl`
- `lsblk`
- `blkid`
- `mount`
- `smartctl`
- `ntfsfix`
- `systemctl`
- `sensors`
- `df`
- `du`
- Bash scripting

## Why This Project Exists

Technical support is not just knowing commands. It is being able to work through symptoms, isolate causes, gather evidence, and communicate a useful next step.

This repository exists to show a documentation-first, support-focused approach to Linux troubleshooting.
