

echo -e "\n[+] Starting iw list\n"
# iw list   # esto da la lista larguisima

echo -e "\n[+] Extracting supported interface modes\n"
iw list | grep -A15 "Supported interface modes"

interface_name=$(iw dev | grep Interface | awk '{print $2}')

echo -e "\n[+] Interface: $interface_name\n"
# ifconfig = Version antigua
# ip link = version moderna
#
echo -e "\n[+] Show all interfaces\n"
ip -br link
sleep 1

#echo -e "\n[+] Show MAC address\n"
#ip link show

echo -e "\n[+] Wireless interface\n"
iw dev | grep wl
echo -e "[+] WI-FI name"
iw dev | grep Interface

#   
   echo -e "\n[+] Ip address (ip -br addr) \n"
   ip -br addr

## Turn OFF and Turn ON 

#   echo -e "\n[+] Turn off the interface:  \n"
#   sudo ip link set $interface_name down
#   sleep 2
#   echo -e "\n[+] It's off: \n"
#   ip -br addr | grep $interface_name
#   echo -e "\n[+] Turn on the interface:  \n"
#   sudo ip link set $interface_name up
#   sleep 2
#
#
#   echo -e "\n[+] It's on:  \n"
#   ip -br addr | grep $interface_name

echo -e "\n[+] Actual interface mode:\n"
iw dev $interface_name info | grep "type"

# sudo ifconfig $interface_name down
# sudo ifconfig $interface_name up

# sudo iw $interface_name info


#echo -e "\n[+] Change to 'Monitor'"
#sudo ip link set $interface_name down
#sleep 1
#sudo iw dev $interface_name set type monitor
#sleep 1
#sudo ip link set $interface_name up
#sleep 1
#iw dev $interface_name info | grep "type"



# echo -e "\n[+] Change to 'Managed'"
# 
# sudo ip link set $interface_name down
# sleep 1
# sudo iw dev $interface_name set type managed
# sleep 1
# sudo ip link set $interface_name up
# sleep 2

# iw dev $interface_name info | grep "type"

echo -e "\n[+] Conmected to"
iw dev $interface_name link | grep "SSID:"
sleep 1
echo -e "\n[+] Available network"
sudo iw dev $interface_name scan | grep "SSID:"


