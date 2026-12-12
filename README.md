# Discord-Dpi

Lightweight, **Discord-only** DPI bypass for Windows. Access Discord at full speed without a VPN — and without slowing down your internet, breaking websites, or touching your DNS.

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

## License

Released under the [MIT License](LICENSE).
