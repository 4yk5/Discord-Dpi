# Security Policy

## Supported Versions

| Version | Supported |
| ------- | --------- |
| main    | Yes       |

---

## Binary Integrity & Scope

- `1.Install_Discord-Dpi.bat`, `2.Remove_Discord-Dpi.bat`, and `lib/common.bat` are plain-text Windows batch scripts that you can inspect before running.
- Administrator privileges (UAC) are requested solely to register the Windows service and load the local `WinDivert` packet-filtering driver.
- Filtering is restricted exclusively to the domains listed in `config/discord_blacklist.txt`.

---

## Reporting a Vulnerability

If you discover a security issue in the scripts, service permissions, or repository configuration:

1. **Do not disclose it publicly** in a public issue or Pull Request.
2. Report it privately using **GitHub Security Advisories** (`Security` tab → `Report a vulnerability`).
3. Include clear steps to reproduce the issue and any relevant Windows version / environment details.

Reports are reviewed promptly and patched as soon as possible.
