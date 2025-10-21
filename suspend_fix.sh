echo "blacklist spd5110" | sudo tee /etc/modprobe.d/blacklist-spd5110.conf
echo "blacklist spd5118" | sudo tee /etc/modprobe.d/blacklist-spd5118.conf
echo "options nvidia NVreg_PreserveVideoMemoryAllocations=1" | sudo tee /etc/modprobe.d/nvidia-suspend.conf
sudo update-initramfs -u
sudo systemctl enable nvidia-suspend.service
sudo systemctl enable nvidia-resume.service
sudo systemctl enable nvidia-hibernate.service
sudo reboot
