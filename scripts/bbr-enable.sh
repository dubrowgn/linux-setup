#!/bin/bash

sudo modprobe tcp_bbr
	&& echo "tcp_bbr" | sudo tee /etc/modules-load.d/bbr.conf
	&& echo "net.ipv4.tcp_congestion_control=bbr" | sudo tee /etc/sysctl.d/99-bbr.conf
	&& sudo sysctl --system
