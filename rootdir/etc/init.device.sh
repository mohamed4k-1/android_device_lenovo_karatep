#! /vendor/bin/sh

# lenovo id
BOARD_ID_PATH=/sys/devices/soc0/platform_lenovo_hardware_type
BOARD_ID="$(cat $BOARD_ID_PATH 2>/dev/null)"

if [ "$BOARD_ID" = "S82939CA1" ] || [ "$BOARD_ID" = "S82939GA1" ] ; then
   setprop vendor.karatep.multisim none
else
   setprop vendor.karatep.multisim dsds
fi
