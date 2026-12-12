# Discord-Dpi

Lightweight, **Discord-only** DPI bypass for Windows. Access Discord at full speed without a VPN, and without slowing down your internet, breaking websites, or touching your DNS.

![Platform](https://img.shields.io/badge/Platform-Windows-0078D6.svg)
![Scope](https://img.shields.io/badge/Scope-Discord%20Only-5865F2.svg)
![DNS](https://img.shields.io/badge/DNS-Untouched-2ea44f.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

---

## Why Discord-Dpi?

Standard DPI bypass tools apply packet splitting, fake TTL packets, and forced DNS redirects **globally** across your entire network interface. As a result, they often cause:

- Slower overall internet and download speeds
- Broken websites or failed TLS handshakes on unrelated services
- Higher ping, packet loss, or stuttering in online games
- Unwanted changes to your system DNS settings

**Discord-Dpi eliminates all of that** by isolating filtering strictly to Discord domains:

| | Standard Global DPI Tools | Discord-Dpi |
| :--- | :--- | :--- |
| **Traffic Scope** | Affects every app, browser & game | **Discord domains only** |
| **Internet & Download Speed** | Often degraded globally | **Full speed everywhere else** |
| **Other Websites** | Some sites fail to load | **Completely unaffected** |
| **Online Games & Ping** | Can trigger lag / instability | **Zero impact** |
| **System DNS** | Redirected / modified | **Left untouched** |

---

## Features

- **Strict Domain Isolation:** Only matches domains listed in [`config/discord_blacklist.txt`](config/discord_blacklist.txt) (`discord.com`, `gateway.discord.gg`, `cdn.discordapp.com`, `discord.media`, `discord.gg`, etc.).
- **Zero Speed Loss:** Browsers, Steam, downloads, and games never pass through DPI filtering.
- **No VPN Overhead:** Connects directly without third-party VPN routing or ping spikes.
- **One-Click Windows Service:** Installs cleanly as an auto-start service (`x86` & `x86_64` auto-detected) and removes cleanly with a single script.

---

## Quick Start

1. Download the repository (**Code → Download ZIP**) and extract it to a permanent folder (for example `C:\Discord-Dpi` or your Desktop).
2. Double-click **`1.Install_Discord-Dpi.bat`** and accept the Administrator (UAC) prompt.
3. Wait for `[SUCCESS] Discord-Dpi is RUNNING`, then open Discord.

> **Important:** The Windows service runs directly from the extracted folder and starts automatically with Windows. Do not move or delete the folder while the service is active.

### Uninstall

Run **`2.Remove_Discord-Dpi.bat`** as Administrator to stop and completely remove the background service and driver.

---

## Project Structure

```text
Discord-Dpi/
├── 1.Install_Discord-Dpi.bat   # Installs and starts the auto-start service
├── 2.Remove_Discord-Dpi.bat    # Stops and removes the service cleanly
├── config/
│   └── discord_blacklist.txt   # Discord-only domain whitelist/filter list
├── lib/
│   └── common.bat              # Architecture detection, UAC & service helpers
├── bin/
│   ├── x86/                    # 32-bit runtime binaries
│   └── x86_64/                 # 64-bit runtime binaries
├── LICENSE
└── README.md
```

---

## Third-Party Binaries & Verification

The `bin/` folder bundles unmodified, signed upstream binaries so installation works out of the box:

- [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) (`v0.2.3rc3`, Apache-2.0)
- [WinDivert](https://github.com/basil00/WinDivert) (LGPL-3.0 / GPL-2.0, EV-signed kernel driver)

You can verify every binary in PowerShell (`Get-FileHash <path> -Algorithm SHA256`) against these SHA-256 checksums:

| File | SHA-256 |
| :--- | :--- |
| `bin/x86_64/goodbyedpi.exe` | `8d412b094bb9c137ff25ba9a794d1122ecc84bb776debff6c249723a13cc31cd` |
| `bin/x86_64/WinDivert.dll` | `6110bfa44667405179c3e15e12af1b62037e447ed59b054b19042032995e6c7e` |
| `bin/x86_64/WinDivert64.sys` | `e69b5ba3f0cd6cfb2983e442636e7f0b342b61b15264b0328317d4559c82cf50` |
| `bin/x86/goodbyedpi.exe` | `66e202c9fce9e769e2bc791b7fd6f56f21eab59f607f4ed0724e0c68c430dd1f` |
| `bin/x86/WinDivert.dll` | `625ffdd95bfabff32d0e8a95beabcd303c01c8bba73b90402d4e84d6e15dd8e5` |
| `bin/x86/WinDivert32.sys` | `29ca5ceb59c9c6993a349e82b1fd46078e6f8a302764153ab84fa22e382fcdca` |
| `bin/x86/WinDivert64.sys` | `e69b5ba3f0cd6cfb2983e442636e7f0b342b61b15264b0328317d4559c82cf50` |

---

## License

Scripts and configuration in this repository are released under the [MIT License](LICENSE).
