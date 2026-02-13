# 🖱️ Lenovo ThinkPad A475 Touchpad Fix (Ubuntu)

A one-command solution to fix the non-working touchpad issue on Lenovo ThinkPad A475 running Ubuntu Linux.

---

## 🚀 One-Line Installation (Recommended)

Open Terminal and run:

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/ousafyousaf/lenovo-a475-touchpad-fix/main/auto_setup.sh)"
```

Enter your password when prompted.

The script will:

1. Backup GRUB
2. Add required kernel parameters:
   i8042.nopnp=1 i8042.reset
3. Update GRUB
4. Reboot the system automatically

After reboot, the touchpad should work properly.

---

## 📥 Manual Installation

```bash
wget https://raw.githubusercontent.com/ousafyousaf/lenovo-a475-touchpad-fix/main/touchpad_fix.sh
chmod +x touchpad_fix.sh
./touchpad_fix.sh
```

---

## 🔄 Restore Original GRUB (If Needed)

```bash
sudo cp /etc/default/grub.bak /etc/default/grub
sudo update-grub
sudo reboot
```

---

## 📜 License

MIT License

If this helped you, please ⭐ star the repository.
