#!/bin/bash

# Function to prompt the user for confirmation
confirm_step() {
    local step_name="$1"
    while true; do
        read -p "Do you want to run: [$step_name]? (y/n): " choice
        case "$choice" in
            [Yy]* ) return 0;;
            [Nn]* ) return 1;;
            * ) echo "Please answer yes (y) or no (n).";;
         esac
    done
}

echo "=== Starting SteamOS & KeyD Setup Script ==="
echo "--------------------------------------------"

# 1. Disable SteamOS readonly
if confirm_step "Disable SteamOS readonly"; then
    sudo steamos-readonly disable
else
    echo "Skipped: Disable SteamOS readonly"
fi
echo ""

# 2. Initialize Pacman keys
if confirm_step "Initialize Pacman keys and reset signatures"; then
    sudo pacman-key --init
    sudo pacman-key --populate archlinux
    sudo pacman-key --populate holo
##    sudo pacman-key --refresh-keys
else
    echo "Skipped: Pacman key initialization"
fi
echo ""

# 3. Install KeyD
if confirm_step "Install KeyD via pacman"; then
    sudo pacman -S keyd
else
    echo "Skipped: KeyD installation"
fi
echo ""

# 4. Copy default config
if confirm_step "Copy default.conf to /etc/keyd/"; then
    sudo cp /home/deck/Desktop/default.conf /etc/keyd/
else
    echo "Skipped: Copying config file"
fi
echo ""

# 5. Start and reload KeyD
if confirm_step "Start and reload KeyD service"; then
    sudo systemctl start keyd
    sudo keyd reload
else
    echo "Skipped: Starting KeyD"
fi
echo ""

# 6. Check status and logs
if confirm_step "View KeyD systemctl status and logs. This is final step.  Close the log viewer afterwards using CTRL+C."; then
    systemctl status keyd
    sudo journalctl -eu keyd
else
    echo "Skipped: Status and logs view"
fi

echo ""
echo "Your default.conf file should look like this:"
echo "..."
echo "======================="
echo "[ids]"
echo "046d:c08b"
echo ""
echo "[global]"
echo "layer_indicator = 1"
echo ""
echo "[main]"
echo ""
echo "mouseforward = leftcontrol"
echo "mouseback = leftshift"
echo ""
echo "======================="
echo "..."
echo ""
echo "=== Script finished ==="
