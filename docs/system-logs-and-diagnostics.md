# System Logs and Diagnostics

## Problem
A system is unstable, slow, failing intermittently, or showing unclear errors.

## Goal
Use logs and system diagnostics to gather evidence before changing configuration.

## Common Symptoms

- application crashes
- services fail to start
- slow boot times
- random device disconnects
- unexplained performance drops

## Tools Used

- `journalctl`
- `systemctl`
- `dmesg`
- `top`
- `free -h`
- `sensors`
- `ps`

## Troubleshooting Workflow

### 1. Check the system journal
Use the journal to find service errors, boot failures, and warnings.

```bash
journalctl -xb
```

For a specific service:

```bash
journalctl -u service-name
```

### 2. Check service state

```bash
systemctl status service-name
```

This is useful for confirming whether a service failed, restarted repeatedly, or exited cleanly.

### 3. Review kernel messages
For hardware and lower-level issues:

```bash
dmesg | tail -n 50
```

Useful for:
- USB issues
- GPU resets
- storage timeouts
- device detection problems

### 4. Check memory and process pressure

```bash
free -h
top
ps aux --sort=-%mem | head
```

### 5. Check thermal data when performance feels inconsistent

```bash
sensors
```

## Notes

Logs are most useful when paired with timing.

A good support question is: "What happened right before the issue started?"

That helps narrow journal searches and improves the odds of finding the real cause instead of background noise.

## Example Commands

```bash
journalctl -xb
journalctl -u NetworkManager
systemctl status pipewire
dmesg | tail -n 50
free -h
top
sensors
```
