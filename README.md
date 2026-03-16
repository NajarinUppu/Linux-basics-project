# Linux Basics Project (Day 1)

## Overview
This project demonstrates core Linux administration tasks:
- User and group management
- Permissions and ownership
- Cron job scheduling
- Troubleshooting common errors

## Steps Implemented
1. Created users `devuser1` and `devuser2`.
2. Created group `devops-team` and added users.
3. Created shared directory `/opt/devops-project` with group ownership and permissions.
4. Configured a cron job for `devuser1` to append "Hello DevOps" to `/tmp/devops.log` every minute.
5. Simulated and resolved a permission error.

## Files
- `setup.sh` → Automation script for user/group/directory setup.
- `cronjob.txt` → Cron job configuration.
- `troubleshooting.md` → Notes on errors and fixes.
