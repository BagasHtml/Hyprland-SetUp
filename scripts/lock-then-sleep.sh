#!/bin/bash

# Lock dulu
swaylock

# Tunggu sampai swaylock aktif (sedikit delay biar aman)
sleep 0.5

# Lalu sleep
systemctl suspend
