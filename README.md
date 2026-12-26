# Netgear CG3000-2STAUS (OpenWrt bmips/bcm3383) - USB Audio & Squeezelite

Pre-compiled USB Audio (snd-usb-audio.ko) kernel modules for Netgear CG3000-2STAUS running OpenWrt SNAPSHOT (bmips/bcm3383, vermagic=6.12.94 SMP mod_unload BMIPS 32BIT), plus an automated installer for Squeezelite and ALSA.

## Compatibility
- Device: Netgear CG3000-2STAUS (bmips/bcm3383)
- Kernel Vermagic: 6.12.94 SMP mod_unload BMIPS 32BIT (verify with uname -a before installing)

## Quick Install
1. Copy this folder to /tmp/usb-audio on your router:
   scp -O -r modules lib install.sh root@192.168.0.251:/tmp/usb-audio/

2. Run the installer over SSH:
   ssh root@192.168.0.251 "cd /tmp/usb-audio && sh install.sh"

3. Plug in your USB DAC/audio adapter, check aplay -l and squeezelite -l, and configure /etc/config/squeezelite:
   uci set squeezelite.options.enabled="1"
   uci set squeezelite.options.name="CG3000-Player"
   uci set squeezelite.options.device="hw:0,0"
   uci set squeezelite.options.server_addr="<YOUR_LMS_IP>"
   uci commit squeezelite
   /etc/init.d/squeezelite restart
