# Contributing to Discord-Dpi

Thanks for wanting to help improve **Discord-Dpi**. Contributions, domain list updates, and bug reports are welcome.

---

## Scope & Guidelines

Discord-Dpi has one strict goal: **bypass DPI filtering on Discord traffic only** without affecting other websites, games, downloads, or system DNS settings.

Before opening a Pull Request, please make sure your changes respect these rules:

- **Discord-Only Scope:** Only add official Discord-owned domains to `config/discord_blacklist.txt`. Do not add unrelated domains or global wildcard filters.
- **No DNS Modification:** Do not force custom DNS servers or modify system network adapter DNS settings.
- **Clean Service Lifecycle:** Any changes to `1.Install_Discord-Dpi.bat`, `2.Remove_Discord-Dpi.bat`, or `lib/common.bat` must cleanly stop, clean up, and remove `GoodbyeDPI` and `WinDivert` services on uninstall.
- **Windows Compatibility:** Test batch changes on Windows (`cmd.exe`) for both `x86` and `x86_64` paths and spaces in directory names.

---

## How to Contribute

- **Report a Bug:** Use the [Bug Report](https://github.com/4yk5/Discord-Dpi/issues/new?template=bug_report.yml) template.
- **Request a Domain or Feature:** Use the [Feature / Domain Request](https://github.com/4yk5/Discord-Dpi/issues/new?template=feature_request.yml) template.
- **Submit a Pull Request:**
  1. Fork the repository and create a branch from `main`.
  2. Keep batch scripts readable and test both install (`1.Install_Discord-Dpi.bat`) and removal (`2.Remove_Discord-Dpi.bat`).
  3. Open a Pull Request describing what you changed and how you verified it.

---

## License

By contributing, you agree that your contributions will be licensed under the [MIT License](../LICENSE).
