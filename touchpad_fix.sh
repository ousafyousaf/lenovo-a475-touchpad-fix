#!/bin/bash

echo "🔹 Lenovo A475 Touchpad Fix Script 🔹"

# Backup grub
sudo cp /etc/default/grub /etc/default/grub.bak
echo "✅ Backup created at /etc/default/grub.bak"

# Add parameters if missing
if grep -q "i8042.nopnp" /etc/default/grub; then
    echo "⚡ Parameters already exist"
else
    sudo sed -i 's/GRUB_CMDLINE_LINUX_DEFAULT="\(.*\)"/GRUB_CMDLINE_LINUX_DEFAULT="\1 i8042.nopnp=1 i8042.reset"/' /etc/default/grub
    echo "✅ Parameters added"
fi

echo "🔄 Updating GRUB..."
sudo update-grub

echo "💻 Rebooting system..."
sudo reboot
