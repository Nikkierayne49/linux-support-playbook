# Disk Troubleshooting

## Problem
A disk is not mounting, is mounting read-only, appears missing, or shows signs of corruption or failure.

## Common Symptoms

- External drive not appearing in file manager
- Mount command fails
- Filesystem shown as dirty or inconsistent
- NTFS volume marked unsafe
- Drive performance suddenly slows down

## Likely Causes

- USB or power issue
- Filesystem corruption
- Dirty shutdown state
- Failing hardware
- Incorrect mount point or permissions

## Tools Used

- `lsblk -f`
- `dmesg`
- `journalctl`
- `mount`
- `smartctl`
- `ntfsfix`
- `df -h`
- `du -sh`

## Troubleshooting Workflow

### 1. Confirm the drive is detected

```bash
lsblk -f
sudo dmesg | tail -n 50
```

### 2. Identify the filesystem type
This determines the next repair path.

```bash
lsblk -f
```

Common examples:
- `ext4`
- `ntfs`
- `vfat`
- `exfat`

### 3. Attempt a manual mount

```bash
sudo mount /dev/sdXN /mnt
```

If mount fails, note the exact error message.

### 4. Check for filesystem health or unsafe state
For NTFS:

```bash
sudo ntfsfix /dev/sdXN
```

For Linux filesystems, use the appropriate filesystem repair tools on an unmounted partition.

### 5. Check drive health
If behavior is inconsistent or unusually slow, inspect SMART data.

```bash
sudo smartctl -a /dev/sdX
```

Look for:
- reallocated sectors
- pending sectors
- read error counts
- failing health status

### 6. Review space usage
Sometimes a volume appears broken when it is simply full.

```bash
df -h
du -sh /path/*
```

## Notes

Support work improves when symptoms are separated into categories:

- detection problem
- filesystem problem
- mount/configuration problem
- hardware failure risk

That framing makes the right next step easier to choose.

## Example Commands

```bash
lsblk -f
sudo dmesg | tail -n 50
sudo mount /dev/sdXN /mnt
sudo ntfsfix /dev/sdXN
sudo smartctl -a /dev/sdX
df -h
```
