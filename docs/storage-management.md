# Storage Management

## Goal
Keep systems usable by monitoring disk space, separating active and archival data, and identifying large files before they become support issues.

## Common Tasks

- identify large directories
- move cold storage to secondary drives
- verify mount points before transfers
- confirm available free space

## Example Commands

```bash
df -h
du -sh ~/* | sort -h
lsblk -f
```

## Notes

Storage support is easier when you treat space as a workflow problem, not just a cleanup problem. A simple strategy for active, warm, and cold data reduces repeated user pain.
