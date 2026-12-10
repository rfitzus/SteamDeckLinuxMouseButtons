# SteamDeckLinuxMouseButtons

Map Side Mouse Buttons(Forward and Back) to Shift and Control.  

Complete these steps to map the mouse side buttons to Shift and Control.

OR...

Run the "setup-keyd.sh" file to run these with a script. Update the shell script file locations accordingly.

You must repeat this after every SteamDeck update.  The SteamDeck updates wipe anything configured with sudo.

### Disable SteamOS readonly

```
sudo steamos-readonly disable
```

### Initialize Pacman and Reset signatures for Pacman
```
sudo pacman-key --init
sudo pacman-key --populate archlinux
sudo pacman-key --populate holo
sudo pacman-key --refresh-key
```

### Install KeyD

```
sudo pacman -S keyd
```

### Copy the Default Config File to KeyD Directory
```
sudo cp /home/deck/Desktop/default.conf /etc/keyd/
```

### Start KeyD

```
sudo systemctl start keyd
```

### Confirm KeyD is Running

```
sudo keyd reload
systemctl status keyd
sudo journalctl -eu keyd
```
