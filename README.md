# Discord-Dpi

by [4yk5](https://github.com/4yk5)

A minimal Windows setup for **GoodbyeDPI** (`v0.2.3rc3`) configured to work **only on Discord domains**, without touching your other apps, games, downloads, or system DNS.

## Why?

Default GoodbyeDPI scripts apply packet splitting and fake TTL packets (`-5 --set-ttl 5`) to all traffic on your PC and redirect every DNS query to another server. That often causes lag in games, broken websites, and slower browsing.

**Discord-Dpi** only filters Discord:
- Uses `--blacklist` with [`config/discord_blacklist.txt`](config/discord_blacklist.txt) so only Discord and its subdomains (`discord.com`, `gateway.discord.gg`, `cdn.discordapp.com`, `*.discord.media`, etc.) are affected.
- Leaves your existing DNS settings untouched.
- Installs as an auto-start Windows service with two simple scripts (`Install_Discord-Dpi.bat` and `Remove_Discord-Dpi.bat`).

## Usage

1. Download the repo (`Code -> Download ZIP`) and extract it somewhere permanent (like your Desktop or `C:\Discord-Dpi`).
2. Run **`Install_Discord-Dpi.bat`** and accept the Administrator (UAC) prompt.
3. Wait until it says `[SUCCESS] Discord-Dpi is RUNNING`, then open Discord.

The service starts automatically on Windows boot. Do not move or delete the folder while the service is installed.

To stop and remove it, run **`Remove_Discord-Dpi.bat`**.

## Structure

```text
Discord-Dpi/
├── Install_Discord-Dpi.bat
├── Remove_Discord-Dpi.bat
├── README.md
├── LICENSE
├── bin/
│   ├── x86/
│   └── x86_64/
├── config/
│   └── discord_blacklist.txt
└── lib/
    └── common.bat
```

## Credits & Licenses

- Scripts and config by **[4yk5](https://github.com/4yk5)** ([MIT License](LICENSE)).
- Bundled binaries in `bin/`:
  - [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) (`v0.2.3rc3`) by ValdikSS (Apache-2.0)
  - [WinDivert](https://github.com/basil00/WinDivert) by basil00 (LGPL-3.0 / GPL-2.0)
