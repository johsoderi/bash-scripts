#!/usr/bin/env bash
#title:       varp.bash
#description: Adds vendor name to arp -a
#author:      Johannes Söderberg Eriksson - DevOps18
#date:        2020-11-08
#usage:       [chmod u+x] ./varp.bash
#version:     0.01
#    example line:
#    ? (192.168.250.1) at 10:f3:11:ee:8f:60 on en0 ifscope [ethernet] Cisco Systems, Inc

arp -a | while read line
do
   macaddr="$(echo $line | awk 'BEGIN { FS = " at " } ; {print $2}' | awk 'BEGIN { FS = " " } ; {print $1}')"
   macaddr="$(printf '%s' "$macaddr" | awk '{ print toupper($0) }' | sed 's/^0:/00/g' | sed 's/$0:/00/g' | sed 's/:0:/00/g')"

   lookup="https://api.macvendors.com/$macaddr"
   sleep 0.51 # API limit: 2requests/sec
   manu=$(curl -s $lookup | awk 'BEGIN { FS = ":" } ; {print $1}' | sed 's/{"errors"/<vendor not found>/g')
   echo "$line $manu"
done