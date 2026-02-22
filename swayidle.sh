#!/bin/bash

swayidle -w \
	timeout 300 'qs -c noctalia-shell ipc call lockScreen lock' \
	timeout 450 'swaymsg "output * power off"' resume 'swaymsg "output * power on"' \
	timeout 600 'systemctl suspend' \
	timeout 900 'systemctl hibernate' \
	before-sleep 'qs -c noctalis-shell ipc call lockScreen lock'
