#!/bin/bash

# 1. Install applications at the steam os layer

# Define the list of Flatpak application IDs to install
apps_to_install=(
    org.chromium.Chromium        # Browser
    com.bitwarden.desktop        # Bitwarden password manager
    com.spotify.Client           # Music
    md.obsidian.Obsidian         # Notes
    org.videolan.VLC             # Video playback
    org.audacityteam.Audacity    # Recording, sound editing
    io.github.dvlv.boxbuddyrs    # Distrobox image management
    org.flameshot.Flameshot      # Screenshots
    org.gnome.Calculator         # Calculator
    org.signal.Signal            # Signal
)

echo "Starting installation of applications from Flathub..."

# Loop through the list and install each application
for app_id in "${apps_to_install[@]}"; do
    echo "Installing $app_id..."
    # The -y flag automatically confirms the installation prompt
    flatpak install flathub "$app_id" -y
    if [ $? -eq 0 ]; then
        echo "$app_id installed successfully."
    else
        echo "Failed to install $app_id."
    fi
done

echo "Installation process complete."

# 2. Setup your password. Not necessary atm.
# Need this so we can sudo
echo "Setup passwd. Not actually necessary so you could exit."
passwd

# 3. Setup your distro
# We create it programatically here, but you can also create it through BoxBuddy
echo "Create ubuntu distrobox"
distrobox create -n ubuntu -i ubuntu:20.04

# 3. Setup github
echo "Create ssh key for github"
ssh-keygen



