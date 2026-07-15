#!/bin/bash
ISO=$(ls -t /home/lucian/phantom-os-v3/output/phantom-os-*.iso 2>/dev/null | head -1)

echo "=== Phantom OS Flash Tool ==="

# Auto-detect USB devices
USB_LIST=$(lsblk -d -o NAME,SIZE,TRAN,MODEL | awk 'NR>1 && $3=="usb" {print}')
USB_COUNT=$(echo "$USB_LIST" | grep -c . 2>/dev/null || echo 0)

if [ -z "$USB_LIST" ] || [ "$USB_COUNT" -eq 0 ]; then
    echo "ERROR: No USB devices found. Connect a USB stick and retry."
    exit 1
fi

if [ "$USB_COUNT" -eq 1 ]; then
    USB_NAME=$(echo "$USB_LIST" | awk '{print $1}')
    DEVICE="/dev/$USB_NAME"
    echo "Auto-detected USB device: $DEVICE"
else
    echo "Multiple USB devices found:"
    echo ""
    echo "  #  NAME     SIZE  TRAN  MODEL"
    i=1
    while IFS= read -r line; do
        echo "  $i) $line"
        i=$((i+1))
    done <<< "$USB_LIST"
    echo ""
    read -p "Select device number [1-$USB_COUNT]: " CHOICE
    if ! echo "$CHOICE" | grep -qE '^[0-9]+$' || [ "$CHOICE" -lt 1 ] || [ "$CHOICE" -gt "$USB_COUNT" ]; then
        echo "ERROR: Invalid selection."
        exit 1
    fi
    USB_NAME=$(echo "$USB_LIST" | sed -n "${CHOICE}p" | awk '{print $1}')
    DEVICE="/dev/$USB_NAME"
fi

# Read device attributes
DEV_INFO=$(lsblk -d -o NAME,SIZE,TRAN,MODEL "$DEVICE" | awk 'NR==2')
DEV_TRAN=$(echo "$DEV_INFO" | awk '{print $3}')
DEV_SIZE_STR=$(echo "$DEV_INFO" | awk '{print $2}')
DEV_MODEL=$(echo "$DEV_INFO" | awk '{$1=$2=$3=""; print $0}' | sed 's/^ *//')

# Refuse non-USB transports
if [ "$DEV_TRAN" != "usb" ]; then
    echo "ERROR: Device $DEVICE has transport '$DEV_TRAN', not usb. Refusing to flash."
    exit 1
fi

# Check size between 8GB and 128GB
DEV_SIZE_BYTES=$(lsblk -d -b -o SIZE "$DEVICE" | awk 'NR==2')
SIZE_8GB=8589934592
SIZE_128GB=137438953472
if [ "$DEV_SIZE_BYTES" -lt "$SIZE_8GB" ] || [ "$DEV_SIZE_BYTES" -gt "$SIZE_128GB" ]; then
    echo "ERROR: Device size $DEV_SIZE_STR is outside the accepted range (8GB–128GB)."
    exit 1
fi

echo ""
echo "  Device:    $DEVICE"
echo "  Model:     ${DEV_MODEL:-unknown}"
echo "  Size:      $DEV_SIZE_STR"
echo "  Transport: $DEV_TRAN"
echo "  ISO:       $ISO"
echo ""
read -p "Type FLASH to confirm writing to $DEVICE: " CONFIRM
[ "$CONFIRM" != "FLASH" ] && { echo "Aborted."; exit 1; }

wipefs -a $DEVICE
sgdisk --zap-all $DEVICE
dd if=/dev/zero of=$DEVICE bs=1M count=10

dd if="$ISO" of=$DEVICE bs=4M oflag=direct status=progress
sync

echo "Flash complete."
