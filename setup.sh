#!/bin/bash
# Setup Script — System Health Check
# From Clone the Project to Done in one file
# Works on any Linux VM or Server

echo "=== 1. Clone the Project ==="
echo "If you already cloned, skip this step."
echo "Run this if you haven't cloned yet:"
echo "git clone https://github.com/menzoh/system-health-check.git"
echo "cd system-health-check"
echo ""
read -p "Press Enter to continue..."

echo ""
echo "=== 2. Check Requirements ==="
bash --version | head -n 1
curl --version | head -n 1
python3 --version
git --version

echo ""
echo "=== 3. Create .env File ==="
if [ -f ".env" ]; then
  echo ".env already exists, skipping."
else
  echo "Enter your secrets (paste, no spaces around =):"
  read -p "TELEGRAM_BOT_TOKEN: " TELEGRAM_BOT_TOKEN
  read -p "TELEGRAM_CHAT_ID: " TELEGRAM_CHAT_ID
  read -p "DISCORD_WEBHOOK_URL: " DISCORD_WEBHOOK_URL

  cat > .env <<EOF
TELEGRAM_BOT_TOKEN=$TELEGRAM_BOT_TOKEN
TELEGRAM_CHAT_ID=$TELEGRAM_CHAT_ID
DISCORD_WEBHOOK_URL=$DISCORD_WEBHOOK_URL
EOF
  echo ".env created ✅"
fi

echo ""
echo "=== 4. Make Scripts Executable ==="
chmod +x system_status.sh system_summary.sh
echo "Done ✅"

echo ""
echo "=== 5. Test Manually ==="
echo "Testing system_status.sh..."
./system_status.sh
cat status.txt
echo ""
echo "Testing system_summary.sh..."
./system_summary.sh
echo "Check Telegram + Discord — did you get the messages?"

echo ""
echo "=== 6. Setup Cron ==="
echo "Adding 8am Alert + 8pm Summary..."
PROJECT_DIR="$(pwd)"
(crontab -l 2>/dev/null | grep -v "system_status.sh" | grep -v "system_summary.sh"; echo "0 8 * * * $PROJECT_DIR/system_status.sh"; echo "0 20 * * * $PROJECT_DIR/system_summary.sh") | crontab -
crontab -l
echo "Cron added ✅"
echo "- 8:00 AM = Alert check (only if problem)"
echo "- 8:00 PM = Daily summary (always sends)"

echo ""
echo "=== 7. Push to GitHub (Optional) ==="
echo "Run these if you want to push:"
echo "git add system_status.sh system_summary.sh README.md SETUP.md .gitignore setup.sh"
echo 'git commit -m "System Health Check v1.1"'
echo "git push"
echo ""
echo "NEVER run: git add .env"

echo ""
echo "=== DONE! ✅ ==="
echo "Your VM / Server is now monitored:"
echo "- 8am Alert + 8pm Summary"
echo "- Telegram + Discord"
echo "- Secrets safe in .env"
