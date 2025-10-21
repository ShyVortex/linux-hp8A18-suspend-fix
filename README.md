# HP 8A18 Suspend Fix for Ubuntu-Based Systems

This repository provides a simple fix for suspend and resume issues affecting **HP laptops with 8A18 motherboards** running **Ubuntu or other Debian-based distributions**.  
The issue is typically caused by conflicts between specific SPD drivers (`spd5110`, `spd5118`) and NVIDIA driver behavior during suspend/resume cycles.

---

## Problem Description

Many HP laptops with the **8A18** motherboard experience one or more of the following issues:

- The system fails to **suspend or resume** properly.  
- The screen remains **black after waking** from sleep.  
- The **NVIDIA GPU** does not reinitialize correctly after suspend/hibernate.  

This fix disables problematic SPD kernel modules and ensures that NVIDIA’s suspend/resume services are properly enabled.

---

## What the Fix Does

The provided script performs the following:

1. **Blacklists problematic SPD drivers** to prevent them from loading.
2. **Configures the NVIDIA driver** to preserve video memory allocations across suspend.
3. **Updates the initramfs** to apply the new configuration.
4. **Enables NVIDIA power management services** for suspend, resume, and hibernate.
5. **Reboots** the system to finalize changes.

---

## Usage

Run the provided script with root privileges:

```bash
chmod +x suspend_fix.sh
sudo ./suspend_fix.sh
```

The script will automatically:

- Create blacklist files for `spd5110` and `spd5118`
- Configure NVIDIA suspend options
- Update the initramfs
- Enable NVIDIA systemd services
- Reboot your system

---

## Notes

- Tested on **Ubuntu 24.04 LTS** and **Pop!_OS 24.04** with NVIDIA drivers `535+`.  
- You can verify the fix by suspending the system (`systemctl suspend`) and checking for successful wake-up.  
- To undo the fix, remove the created files in `/etc/modprobe.d/` and re-run `sudo update-initramfs -u`.

---

## Disclaimer

This fix is provided **as-is**, with no guarantees.  
While it’s safe and reversible, apply it at your own risk.  
Always back up your system or test on a non-critical environment first.

---

## Credits

- Tested on HP OMEN models with motherboard **8A18**.  
- Fix based on community findings from Ubuntu forums and NVIDIA developer discussions.

---

## Result

After applying this fix, your HP laptop should:
- Suspend and resume reliably.
- Retain NVIDIA GPU state correctly.
- Avoid black-screen or freeze issues on wake.
