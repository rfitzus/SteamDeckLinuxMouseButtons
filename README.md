# SteamDeckLinuxMouseButtons
Map Mouse Buttons to Shift and Control.

Conplete these steps to map the mouse side buttons to Shift and Control.

## Disable SteamOS readonly

# sudo steamos-readonly disable

### Initialize Pacman and Reset signatures for Pacman

# sudo pacman-key --init
# sudo pacman-key --populate archlinux
# sudo pacman-key --populate holo
# sudo pacman-key --refresh-key


### Install KeyD

# sudo pacman -S keyd

### copy the default conf file

# sudo cp /home/deck/Desktop/default.conf /etc/keyd/

# sudo systemctl start keyd

# sudo keyd reload

# systemctl status keyd

# sudo journalctl -eu keyd
