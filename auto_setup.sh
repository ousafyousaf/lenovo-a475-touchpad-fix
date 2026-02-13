#!/bin/bash

echo "🔹 Lenovo A475 Touchpad Auto Setup 🔹"

# Create touchpad_fix.sh automatically
cat << 'EOF' > ~/touchpad_fix.sh
#!/bin/bash

echo "🔹 Lenovo A475 Touchpad Fix Script 🔹"

# Backup grub
sudo cp /etc/default/grub /etc/default/grub.bak
echo "✅ Backup created at /etc/default/grub.bak"

# Add i8042 parameters if not already present
if grep -q "i8042.nopnp" /etc/default/grub; then
    echo "⚡ GRUB already has i8042 parameters"
else
    sudo sed -i 's/GRUB_CMDLINE_LINUX_DEFAULT="\(.*\)"/GRUB_CMDLINE_LINUX_DEFAULT="\1 i8042.nopnp=1 i8042.reset"/' /etc/default/grub
    echo "✅ i8042 parameters added"
fi

# Update grub
echo "🔄 Updating GRUB..."
sudo update-grub

# Reboot system
echo "💻 Rebooting system..."
sudo reboot
EOF

chmod +x ~/touchpad_fix.sh
~/touchpad_fix.sh
