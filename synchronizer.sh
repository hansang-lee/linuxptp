#!/bin/bash

search_lc="local clock "
search_gm="assuming the grand master role"
search_slave="RS_SLAVE"
search_bmc="selected"
split="clock "

lc_clock_id=""
bm_clock_id=""

journalctl -n 50 -f -u ptp4l.service | while read -r line
do
    msg="[time-sync]: $line"
    if [[ "$line" == *"$search_lc"* ]]; then
        lc_clock_id="${line#*$search_lc}"
        lc_clock_id="${lc_clock_id%% *}"
        echo "$msg"
        echo "  ---> found local clock: $lc_clock_id"
    fi
    if [[ "$line" == *"$search_gm"* ]]; then
        echo "$msg"
        echo "  ---> found GM: Start chrony"
        sudo systemctl start chrony.service
        sudo systemctl stop phc2sys-slave.service
        sudo systemctl start phc2sys-master.service
        echo "local clock id: $lc_clock_id"
        echo " best clock id: $bm_clock_id"
    fi
    if [[ "$line" == *"$search_slave"* ]]; then
        echo "$msg"
        echo "  ---> found SLAVE: Stop chrony"
        sudo systemctl stop chrony.service
        sudo systemctl stop phc2sys-master.service
        sudo systemctl start phc2sys-slave.service
        echo "local clock id: $lc_clock_id"
        echo " best clock id: $bm_clock_id"
    fi
    if [[ "$line" == *"$search_bmc"* ]]; then
        bm_clock_id="${line#*$split}"
        bm_clock_id="${bm_clock_id%% *}"
        echo "$msg"
        echo "  ---> found best master clock: $bm_clock_id"
    fi
done
