#!/system/bin/sh
# Wait for the device to finish booting
until [ "$(getprop sys.boot_completed)" -eq 1 ]; do
  sleep 2
done

# Disable experimental MGLRU
if [ -f /sys/kernel/mm/lru_gen/enabled ]; then
  echo 0 > /sys/kernel/mm/lru_gen/enabled
fi
