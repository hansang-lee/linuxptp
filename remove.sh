#!/bin/bash

# deregister services
sudo systemctl stop ptp4l.service
sudo systemctl stop phc2sys-master.service
sudo systemctl stop phc2sys-slave.service
sudo systemctl stop synchronizer.service
sudo systemctl disable ptp4l.service
sudo systemctl disable phc2sys-master.service
sudo systemctl disable phc2sys-slave.service
sudo systemctl disable synchronizer.service

# remove service files
sudo rm /etc/systemd/system/ptp4l.service
sudo rm /etc/systemd/system/phc2sys-master.service
sudo rm /etc/systemd/system/phc2sys-slave.service
sudo rm /etc/systemd/system/synchronizer.service

# remove linuxptp directory
sudo rm -rf /opt/linuxptp

# reload systemd
sudo systemctl daemon-reload
