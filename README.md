# 🖥️ System Health Check

A simple Bash monitoring tool that checks your VM's and Server's Disk, Memory, and CPU — and alerts you on Telegram + Discord.

Works on any Linux VM or Server: local VM, VPS, AWS EC2, DigitalOcean Droplet, etc.

Built for learning DevOps: Bash, Cron, Git, '.env' secrets, and notifications

## ✨ Features

- Disk usage alert (limit: 80%)
- Memory usage alert (limit: 80%)
- CPU load alert (limit: 2.0)
- Daily 8am alert check — only sends if something is wrong
- Daily 8pm summary — always sends
- Telegram + Discord notifications
- Secrets stored safely in `.env` (never pushed to GitHub)

## 📁 Files

- `system_status.sh` — Checks Disk, Memory, CPU and sends alert if warning
- `system_summary.sh` — Sends daily 8pm summary
- 'setup.sh' the process guide
- 'README.md' this document
- 'SETUP.md' the process guide file
- `.env` — Your secrets (Telegram token, Chat ID, Discord webhook)
- `.gitignore` — Blocks `.env` and logs from GitHub


