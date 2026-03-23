# GPU Driver Issues

## Problem
The system has graphical glitches, poor performance, black screens, or unstable behavior after an update or driver change.

## Common Symptoms

- display flicker
- games crash at launch
- GPU acceleration missing
- desktop stutter
- black screen after login

## Tools Used

- `journalctl`
- `dmesg`
- `lspci`
- `glxinfo`
- `vulkaninfo`

## Troubleshooting Workflow

1. Identify the GPU model and active driver
2. Review recent boot logs and kernel messages
3. Confirm graphics stack tools are available
4. Test whether the issue is system-wide or application-specific
5. Correlate the issue with recent updates or configuration changes

## Example Commands

```bash
lspci -k | grep -A 3 VGA
journalctl -xb | grep -i amd
dmesg | grep -i drm
vulkaninfo | head
```
