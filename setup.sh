set -x
sudo apt install i3 i3status i3lock dunst rofi
mkdir -p ~/.config/i3
cp config ~/.config/i3/
cp volume.sh ~/.config/i3/
cp brightness.sh ~/.config/i3/
cp .Xresources ~/.Xresources
chmod +x ~/.config/i3/volume.sh
chmod +x ~/.config/i3/brightness.sh
sudo cp dunstrc /etc/xdg/dunst/dunstrc
sudo usermod -aG video $USER

