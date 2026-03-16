#!/bin/bash

# === Linux Basics Project Setup ===

# Create users
sudo useradd -m devuser1  # we can use adduser without -m like sudo adduser devuser1
sudo useradd -m devuser2

# Create group
sudo groupadd devops-team

# Add users to group
sudo usermod -aG devops-team devuser1  # -a:append G-Group
sudo usermod -aG devops-team devuser2

# Create shared directory
sudo mkdir -p /opt/devops-project # -p: parent dir

# Change group ownership
sudo chown :devops-team /opt/devops-project  # after chown user:group

# Set permissions (owner + group full access, others none)
sudo chmod 770 /opt/devops-project #user/owner group others drwxrwx--- d-dir 

# Verify setup
echo "=== Verification ==="
id devuser1
id devuser2
ls -ld /opt/devops-project

echo "Setup complete!"
