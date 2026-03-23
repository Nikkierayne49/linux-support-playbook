# Boot Recovery

## Problem
System fails to boot normally and drops into recovery mode, emergency shell, or initramfs.

## Common Symptoms

- Boot stops after disk unlock
- Root filesystem does not mount
- Recovery shell appears instead of desktop
- Errors mention missing UUID, filesystem failure, or dependency failure

## Likely Causes

- Filesystem corruption
- Incorrect UUID in `fstab`
- Damaged initramfs
- Missing or unavailable drive
- Bootloader configuration issue

## Tools Used

- `lsblk -f`
- `blkid`
- `journalctl -xb`
- `mount`
- `fsck`
- `update-initramfs`

## Troubleshooting Workflow

### 1. Confirm available devices
Check whether the expected drives and partitions are present.

```bash
lsblk -f
blkid
```

### 2. Verify the root filesystem target
Compare actual UUID values against `/etc/fstab` and boot configuration.

```bash
cat /etc/fstab
blkid
```

### 3. Review recent boot logs
Check what failed during boot.

```bash
journalctl -xb
```

Look for:
- mount failures
- dependency failures
- missing block devices
- timeout messages

### 4. Attempt a manual mount
If the filesystem exists, attempt mounting it manually to verify whether the issue is configuration or filesystem health.

```bash
sudo mount /dev/sdXN /mnt
```

### 5. Run filesystem checks if needed
Only do this against an unmounted filesystem.

```bash
sudo fsck /dev/sdXN
```

### 6. Rebuild initramfs if the filesystem is healthy
If the issue appears related to boot image or module loading:

```bash
sudo update-initramfs -u
```

## Notes

A useful support habit is separating three questions:

1. Is the drive present?
2. Is the filesystem healthy?
3. Is the system pointing to the correct target?

That sequence prevents unnecessary guessing.

## Example Commands

```bash
lsblk -f
blkid
journalctl -xb
sudo mount /dev/mapper/cryptdata /mnt
sudo fsck /dev/sdXN
sudo update-initramfs -u
```
