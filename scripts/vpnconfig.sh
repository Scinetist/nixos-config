#!/bin/sh

cd ~/share/vpns
files=($(ls -A))
for i in "${!files[@]}"; do
    printf "%3d. %s\n" $((i+1)) "${files[$i]}"
done

read -p "Choose vpn: " num
sudo killall openvpn
if [[ $num -ne -1 ]]; then
	sudo openvpn --config "${files[$((num-1))]}" & 
	sleep 0.1
	disown
	sleep 100000000
fi


