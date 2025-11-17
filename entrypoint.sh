set -e
echo $USER
mkdir -p /home/$USER/.config/fish
cd /home/$USER/.config/fish/
wget -O config.fish https://r2pan.spriple.org/config.fish
cd /home/$USER/
wget -O .vimrc https://r2pan.spriple.org/vimrc
/bin/fish
