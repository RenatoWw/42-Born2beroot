#!/bin/bash

arch=$(uname -a)

pcpu=$(grep 'physical id' /proc/cpuinfo | sort | uniq | wc -l)
vcpu=$(grep 'processor' /proc/cpuinfo | wc -l)

totalram=$(free -m | grep Mem | awk '{print $2}')
usedram=$(free -m | grep Mem | awk '{print $3}')
percram=$(free | grep Mem | awk '{printf("%.2f%%", $3 / $2 * 100)}')

totaldisk=$(df -h --total | grep total | awk '{print $2}')
useddisk=$(df -h --total | grep total | awk '{print $3}')
diskperc=$(df -h --total | grep total | awk '{print $5}')

cpuload=$(top -bn1 | grep '^%Cpu' | xargs | awk '{printf("%.1f%%", $2 + $4)}')

lastboot=$(who -b | awk '{print $3" "$4}')

lvm=$(if [ $(lsblk | grep "lvm" | wc -l) -eq 0 ]; then echo no; else echo yes; fi)

tcp=$(grep TCP /proc/net/sockstat | awk '{print $3}')

userslogged=$(users | wc -w)

ip=$(hostname -I)
mac=$(ip link show | grep "ether" | awk '{print $2}')

sudocmds=$(journalctl _COMM=sudo | grep COMMAND | wc -l)

wall "#Architecture: $arch
#CPU physical: $pcpu
#vCPU: $vcpu
#Memory Usage: $usedram/${totalram}MB ($percram)
#Disk Usage: $useddisk/$totaldisk ($diskperc)
#CPU load: $cpuload
#Last boot: $lastboot
#LVM use: $lvm
#Connections TCP: $tcp ESTABLISHED
#User log: $userslogged
#Network: IP $ip ($mac)
#Sudo: $sudocmds cmds"
