# Proton Troubleshooting

## Problem
A Windows game running through Proton fails to launch, crashes, or shows broken audio, input, or graphics behavior.

## Common Symptoms

- game never opens
- launcher opens but game does not
- controller works in one title but not another
- missing audio
- mod or plugin fails under Proton

## Troubleshooting Workflow

1. Confirm the Proton version in use
2. Check whether the issue is game-wide or prefix-specific
3. Review launch options and environment overrides
4. Verify compatibility reports and known workarounds
5. Isolate changes one at a time

## Useful Checks

- Proton version
- Steam Input behavior
- prefix location and integrity
- plugin paths
- launch arguments

## Example Commands

```bash
find ~/.steam -type d -name compatdata
ls ~/.steam/steam/steamapps/compatdata
```
