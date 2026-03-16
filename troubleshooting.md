# Troubleshooting Notes (Day 1 Lab)

This file records common issues encountered while setting up users, groups, permissions, and cron jobs, along with their fixes.

---
touch /opt/devops-project/test.txt Permission denied

## 1. Permission Denied in /opt/devops-project
**Error:**
  touch /opt/devops-project/test.txt Permission denied
  
**Cause:** User not in the `devops-team` group or directory permissions not set correctly.

**Fix:**
```bash
sudo chown :devops-team /opt/devops-project
sudo chmod 770 /opt/devops-project
sudo usermod -aG devops-team devuser1

**2. Cron Job Not Running**
Error: No entries appear in /tmp/devops.log.
Cause: Cron service not active or incorrect syntax.
Fix:
 sudo systemctl status cron
sudo systemctl start cron
sudo systemctl enable cron
sudo crontab -u devuser1 -l   # verify job exists

**3. Output Missing in Log File**
Error: Cron job runs but /tmp/devops.log stays empty.
Cause: Cron uses a minimal environment; echo may not resolve.
Fix:
  * * * * * /bin/echo "Hello DevOps" >> /tmp/devops.log
**4. Debugging Cron Jobs**
Check logs:
grep CRON /var/log/syslog

This shows whether the job executed and any errors.
**5. Editor Confusion (crontab -e)**
Issue: Prompt asks to choose 1–4 (nano, vi, vim.basic, vim.tiny).
Fix: Choose 1 (nano) for simplicity.
Save with CTRL+O, Enter, then exit with CTRL+X.
**6. Removing Cron Jobs**
Fix:
sudo crontab -u devuser1 -e
# Delete the line, save, and exit
Verify removal:
sudo crontab -u devuser1 -l




