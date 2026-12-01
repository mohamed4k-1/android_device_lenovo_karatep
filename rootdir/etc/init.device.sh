#! /vendor/bin/sh

# lenovo id
BOARD_ID_PATH=/sys/devices/soc0/platform_lenovo_hardware_type
BOARD_ID="$(cat $BOARD_ID_PATH 2>/dev/null)"

if [ "$BOARD_ID" = "S82939AA1" ] || [ "$BOARD_ID" = "S82939BA1" ] || [ "$BOARD_ID" = "S82939FA1" ] ; then
   setprop vendor.karatep.multisim dsds
else
   setprop vendor.karatep.multisim none
fi
