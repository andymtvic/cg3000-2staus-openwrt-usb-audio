#!/bin/sh
set -e

echo "Installing 6.12.94 USB Audio kernel modules and libatomic..."
mkdir -p /lib/modules/6.12.94
cp modules/*.ko /lib/modules/6.12.94/
cp -a lib/libatomic.so* /usr/lib/ 2>/dev/null || true

MODS="input-core mc soundcore snd snd-timer snd-pcm snd-hwdep snd-seq-device snd-rawmidi snd-usbmidi-lib snd-usb-audio"
printf "%s\n" $MODS > /etc/modules.d/60-usb-audio
for m in $MODS; do
  insmod /lib/modules/6.12.94/${m}.ko 2>/dev/null || true
done

echo "Fetching and extracting Squeezelite + ALSA packages..."
apk update || true
rm -rf /tmp/apkdl && mkdir -p /tmp/apkdl && cd /tmp/apkdl
apk fetch squeezelite-full alsa-utils alsa-lib alsa-ucm-conf libflac libvorbis libogg0 libmpg123 libsoxr libopus libopusfile libfaad2 libncurses6 terminfo libffmpeg libopenssl3 shine libbz2-1.0 libdav1d libdrm libudev-zero libltdl7
for f in *.apk; do
  apk extract --allow-untrusted --destination / "$f" 2>/dev/null || true
done
cd / && rm -rf /tmp/apkdl

chmod +x /etc/init.d/squeezelite 2>/dev/null || true
/etc/init.d/squeezelite enable
echo "Done! Check 'aplay -l' and 'squeezelite -l', then configure /etc/config/squeezelite."
