# Update system packages
sudo apt update

# Install UFW 
sudo apt install ufw -y

# Enable UFW
sudo ufw --force enable

# Allow SSH traffic
sudo ufw allow ssh

# Deny HTTP traffic
sudo ufw deny http

#UFW status
sudo ufw status verbose

