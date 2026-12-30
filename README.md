# Vhostdeck

A control panel for your Ubuntu server: websites, WordPress, databases, mail, DNS, certificates, backups and
firewall, from the browser and from your iPhone. In 12 languages.

[Website](https://vhostdeck.creatived.it) | [Italiano](README.it.md) | [Releases](https://github.com/Creativedaniel/vhostdeck/releases)

> **Beta.** It runs real sites every day, but it is young software: try it on a new server and keep your own backups.

![Vhostdeck: the list of sites](docs/panel-en.png)

## Requirements

| | |
|---|---|
| OS | Ubuntu **24.04** (recommended) or 22.04, **fresh install** |
| RAM | 4 GB recommended (2 GB without mail) |
| Disk | 30 GB + sites and mailboxes |
| Access | root over SSH |
| Ports | 22, 53 (DNS), 80, 443, 8443 (panel), 8444 (webmail), 25, 465, 587, 993 (mail) |

> ⚠️ Don't install it on a server that already runs another control panel: the installer stops by itself.
> Use a new VPS and bring sites over with **Import from Plesk** (or by copying them).

## Install

On a clean server, as root:

```bash
curl -fsSL https://vhostdeck.creatived.it/get.sh | sudo bash
```

The script downloads the latest release from this repository, checks its signature and starts the installer.
It takes 10 to 15 minutes, asks nothing, and ends with an address like `https://SERVER_IP:8443/setup?token=…`:
open it, choose name, email and password, and you are in.

<details><summary>By hand</summary>

```bash
curl -fLO https://github.com/Creativedaniel/vhostdeck/releases/latest/download/vhostdeck.tar.gz
tar xzf vhostdeck.tar.gz && cd vhostdeck && sudo bash install.sh
```

Useful options: `--no-mail` (no mail server), `--hostname server.example.com`, `--lang it|en`.
</details>

Lost the setup link? `cat /opt/cdpanel/app/storage/app/private/setup.token`, then open `https://SERVER_IP:8443/setup?token=CODE`.

## Free and Pro

| | Free | Pro (coming) |
|---|---|---|
| Sites on the server | 5 | Unlimited |
| Hosting, WordPress, databases, mail, DNS, SSL | Yes | Yes |
| Firewall, Fail2ban, malware scan, security advice, updates | Yes | Yes |
| Local backups and restore | Yes | Yes |
| iPhone app | View everything | View and act |
| CPU, memory and database use per site | No | Yes |
| Cloudflare | No | Yes |
| Off-server backups (S3, SFTP, Drive, Dropbox) | No | Yes |
| WordPress updates with automatic rollback | No | Yes |
| AI assistant, more users and roles | No | Yes |

Free has no time limit and needs no key. Pro is not on sale yet: write to info@creatived.it to be told when it is.

## Features

| Area | What you get |
|---|---|
| **Sites** | Create, aliases, www/non-www, suspend, delete with final backup; per-site overview with disk and traffic |
| **Temporary address** | Each site can get `domain-com.IP.sslip.io` with HTTPS before the DNS moves; one click switches WordPress/PrestaShop/Laravel to it and back |
| **Subdomains** | Each with its own folder, PHP version, SFTP user and certificate |
| **DNS** | Built-in BIND: zones, A/AAAA/CNAME/MX/TXT/SRV/CAA/NS, automatic mail records, secondary DNS, "where does it point" check |
| **App installer** | WordPress, PrestaShop, Joomla, Drupal, Laravel — latest official release, database created for you |
| **WordPress** | All installs in one list, one-click admin login, updates (single, all, automatic with backup first), hardening, maintenance, debug, integrity check |
| **Web protection** | ModSecurity + OWASP CRS (off / detect / block) with blocked-request log and rule exclusions, hotlink protection, custom error pages |
| **PHP** | 7.4–8.5 per site, limits, extra nginx/PHP directives (safe subset), **extensions per version**, max PHP processes per site |
| **SSL** | HTTPS with Let's Encrypt in one click (one site or all), by itself on new sites as soon as the domain points here, auto-renew, wildcard (with DNS here), custom certificates, HSTS |
| **Node.js** | Official 18–24 per site, `npm install`, always-on app published on the domain over HTTPS |
| **Docker** | Install, run containers from an image (ports bound to 127.0.0.1, volumes, env), logs, publish on a domain |
| **Files** | File manager (upload up to 512 MB, edit, zip/unzip, permissions), SFTP with password or key, **extra SFTP accounts** |
| **Git** | Deploy from a repository, **webhook for automatic deploy on push** (GitHub, GitLab, Gitea) |
| **Databases** | MariaDB, safe import/export, Adminer, **remote access from one IP** |
| **Mail** | Mailboxes with quota, forwards, catch-all, autoreply, **per-mailbox spam filters and allow/block lists**, **distribution lists**, optional **ClamAV antivirus**, DKIM/SPF/DMARC, Roundcube webmail |
| **Site mail** | Each site sends with its own SMTP account, DKIM-signed for its own domain only |
| **Backups** | Nightly and manual, restore with safety copy, encrypted off-site copy to S3, SFTP, **Google Drive, Dropbox**, **incremental mode (restic)** |
| **Background work** | Queue workers / long-running commands (Supervisor), cron with presets, progress bar for long tasks |
| **Users and roles** | Multiple **admins**; **Site manager** (only assigned sites, no server pages); **Read-only** |
| **Languages** | English, Italiano, Español, Français, Deutsch, Português (Brasil), Nederlands, Polski, Türkçe, Русский, 日本語, 简体中文 — per user, with a panel default |
| **Security** | 2FA, Fail2ban, firewall, malware scan, per-site Redis users, strict site isolation, **security advisor with a score** |
| **Alerts** | Email and **Telegram**: disk, services, backups, SSL expiry, firewall, per-site disk limit |
| **iPhone app** | Pairing with a one-time QR code confirmed in the panel, no password. Every request is signed by the phone; sensitive actions require Face ID. Page **Phone app** |
| **Uptime checks** | Opens every site each minute: alerts when one goes down and when it recovers |
| **Monitoring** | CPU, memory, disk, network, load — 24 h / 7 d / 30 d |
| **Staging** | Copy a site with files, database and URLs rewritten, hidden from search engines, outgoing mail blocked |
| **Updates** | Settings → Update: upload the signed `.zip` |

## Updating

| From | How |
|---|---|
| Panel | **License and updates**: the panel finds the new version and installs it with one button |
| Terminal | Extract the new `.tar.gz` and run `bash install.sh` again |

Users, sites, mailboxes and settings are kept; a copy of the panel database is saved in `/var/lib/cdpanel/` first.

## How it works

```
Browser ──HTTPS:8443──▶ nginx ──▶ dedicated PHP-FPM (user cdpanel, read-only code)
                                        │ sudo, this one command only
                                        ▼
                         /usr/local/sbin/cdp-agent (root)
                         · closed command list, validated arguments
                         · site files and PHP run as the site's user
                         · secrets never on the command line
```

| Path | Content |
|---|---|
| `/var/www/vhosts/DOMAIN` | Site files, logs, folders |
| `/var/vmail/DOMAIN` | Mailboxes |
| `/var/backups/cdpanel` | Site backups; `_server/` server backup |
| `/etc/cdpanel` | Configuration |
| `/var/log/cdpanel` | Panel logs |

## Troubleshooting

| Problem | Fix |
|---|---|
| Lost password | `cd /opt/cdpanel/app && sudo -u cdpanel php artisan cdpanel:admin you@email` |
| Lost phone (2FA) | `cd /opt/cdpanel/app && sudo -u cdpanel php artisan cdpanel:2fa-off you@email` |
| Panel not responding | `systemctl restart cdpanel-fpm nginx` |
| A task stays "queued" | `supervisorctl restart cdpanel-queue` |
| Mail goes to spam | Check PTR, SPF, DKIM, DMARC (domain's Mail page) |
| Mail doesn't leave | Your provider blocks outbound port 25: ask them to open it |
| Lost setup link | `cat /opt/cdpanel/app/storage/app/private/setup.token` → `https://SERVER_IP:8443/setup?token=CODE` |

## Licence and security

Free to use on your servers, also for work. You may not resell it or redistribute modified copies: see [LICENSE.md](LICENSE.md).
Found a security problem? Write to info@creatived.it instead of opening an issue.
