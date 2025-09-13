# The main file that stops from installing the default drivers.
sudo rm /etc/modprobe.d/blacklist-amdgpu.conf

sudo apt purge xserver-xorg-video-* libgl1-mesa-glx libgl1-mesa-dri xserver-xorg-core
sudo apt autoremove

# Reboot might be needed. Then you will be asked your login and password without any desktop (manager), just the terminal.
# reboot

# The following command will automatically reinstall the default drivers and other required stuff. Choose gdm3, if asked. You might need to reinstall another linux distribution, if you do not have Ubuntu.
sudo apt install --reinstall ubuntu-desktop

# Optional.
# sudo apt update && sudo apt upgrade -y

# Finally. Now scaling and higher refresh rates must work. Tested on Ubuntu 25.04 with Radeon 8060S.
# reboot
