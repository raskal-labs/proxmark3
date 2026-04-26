#!/bin/bash
set -e
cd /opt/proxmark3/repo
git pull
make clean
make -j$(nproc) all
./client/proxmark3 /dev/ttyACM0 --flash --unlock-bootloader --image bootrom/obj/bootrom.elf --image armsrc/obj/fullimage.elf
