# winupdate-fix

Reset a stuck Windows Update: 0x80070002, 0x8024xxxx, stuck at 0%. Keeps the old cache as backup.

Resets Windows Update when it is stuck downloading, fails with 0x80070002 / 0x8024xxxx, or sits at 0% forever. Stops the update services, renames the cache folders and starts everything again.

## Usage

```
winupdate-fix
```

Run it from an **administrator** terminal (right-click > Run as administrator).

## Notes

- Needs admin. Asks before it does anything.
- The old cache folders are kept as `SoftwareDistribution.old` and `catroot2.old`, nothing is deleted.
- Update history in Settings may look empty afterwards. That is expected.
- If updates still fail, run [system-repair](https://github.com/VwcDev/system-repair) next.

## Install

Download `winupdate-fix.cmd` (or clone the repo) and run it from a terminal. Put it in a folder that is on your PATH to call it from anywhere. Windows 10 and 11, nothing else to install.

---

Part of a set of small Windows tools. More on [my profile](https://github.com/VwcDev). MIT licensed.
