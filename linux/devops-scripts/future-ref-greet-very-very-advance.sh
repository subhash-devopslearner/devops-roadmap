#!/bin/bash
# Greet user and show system info

read -p "Enter your name: " name
echo "Hello, $name 👋"
echo "You are currently logged in as $USER"
echo "Today’s date is: $(date)"
echo "You are in directory: $(pwd)"
echo "Your current shell is: $SHELL"
echo "Your home directory is: $HOME"
echo "Your system uptime is: $(uptime -p)"
echo "Your current processes are:"
ps -u $USER --no-headers | awk '{print $1, $2, $3, $4, $11}'
echo "Your disk usage is:"
df -h | grep '^/dev/'
echo "Your memory usage is:"
free -h
echo "Your top 5 memory-consuming processes are:"
ps aux --sort=-%mem | awk 'NR<=6{print $0}'
echo "Your top 5 CPU-consuming processes are:"
ps aux --sort=-%cpu | awk 'NR<=6{print $0}'
echo "Your network interfaces are:"
ip -brief addr show
echo "Your current network connections are:"
ss -tuln
echo "Your environment variables are:"
printenv
echo "Your shell history (last 10 commands) are:"
history | tail -n 10
echo "Your crontab entries are:"
crontab -l 2>/dev/null || echo "No crontab entries found."
echo "Your scheduled system tasks (at jobs) are:"
atq || echo "No scheduled at jobs found."
echo "Your current logged-in users are:"
who
echo "Your system load averages are:"
uptime | awk -F'load average:' '{ print $2 }'
echo "Your system information is:"
uname -a
echo "Your kernel version is:"
uname -r
echo "Your distribution information is:"
if [ -f /etc/os-release ]; then
    cat /etc/os-release
else
    echo "No distribution information found."
fi
echo "Your mounted filesystems are:"
mount | column -t
echo "Your system's scheduled tasks (cron jobs) are:"
cat /etc/crontab
echo "Your system's firewall status is:"
if command -v ufw &> /dev/null; then
    sudo ufw status
elif command -v firewall-cmd &> /dev/null; then
    sudo firewall-cmd --state
else
    echo "No firewall management tool found."
fi
echo "Your system's SELinux status is:"
if command -v sestatus &> /dev/null; then
    sestatus
else
    echo "SELinux is not installed."
fi
echo "Your system's scheduled tasks (systemd timers) are:"
systemctl list-timers --all
echo "Your system's recent log entries (last 10 lines) are:"
sudo journalctl -n 10
echo "Your system's disk I/O statistics are:"
iostat
echo "Your system's network statistics are:"
netstat -s
echo "Your system's hardware information is:"
lshw -short
echo "Your system's PCI devices are:"
lspci
echo "Your system's USB devices are:"
lsusb
echo "Your system's block devices are:"
lsblk
echo "Your system's mounted filesystems are:"
findmnt
echo "Your system's active services are:"
systemctl list-units --type=service --state=running
echo "Your system's failed services are:"
systemctl --failed
echo "Your system's recent failed login attempts are:"
sudo journalctl -p err | grep 'Failed password' | tail -n 10
echo "Your system's current SELinux mode is:"
if command -v getenforce &> /dev/null; then
    getenforce
else
    echo "SELinux is not installed."
fi
echo "Your system's current AppArmor status is:"
if command -v aa-status &> /dev/null; then
    aa-status
else
    echo "AppArmor is not installed."
fi
echo "Your system's current kernel modules are:"
lsmod
echo "Your system's current udev rules are:"
udevadm info --export-db | head -n 20
echo "Your system's current sysctl settings are:"
sysctl -a | head -n 20
echo "Your system's current mounted NFS shares are:"
mount | grep nfs || echo "No NFS shares mounted."
echo "Your system's current Samba shares are:"
smbstatus || echo "No Samba shares found."
echo "Your system's current Docker containers are:"
if command -v docker &> /dev/null; then
    docker ps -a
else
    echo "Docker is not installed."
fi
echo "Your system's current Kubernetes pods are:"
if command -v kubectl &> /dev/null; then
    kubectl get pods --all-namespaces
else
    echo "kubectl is not installed."
fi
echo "Your system's current virtual machines are:"
if command -v virsh &> /dev/null; then
    virsh list --all
else
    echo "libvirt is not installed."
fi
echo "Your system's current users and their last login times are:"
lastlog | head -n 10
echo "Your system's current sudoers are:"
sudo cat /etc/sudoers || echo "No sudoers file found."
echo "Your system's current SSH configuration is:"
cat /etc/ssh/sshd_config | grep -v '^#' | grep -v '^$' || echo "No SSH configuration found."
echo "Your system's current firewall rules are:"
if command -v iptables &> /dev/null; then
    sudo iptables -L
else
    echo "iptables is not installed."
fi
echo "Your system's current fail2ban status is:"
if command -v fail2ban-client &> /dev/null; then
    sudo fail2ban-client status
else
    echo "fail2ban is not installed."
fi
echo "Your system's current audit logs are:"
if command -v ausearch &> /dev/null; then
    sudo ausearch -m USER_LOGIN -ts today | tail -n 10
else
    echo "auditd is not installed."
fi
echo "Your system's current mounted filesystems and their usage are:"
df -hT | grep '^/dev/' || echo "No mounted filesystems found."
echo "Your system's current network interfaces and their statistics are:"
if command -v ethtool &> /dev/null; then
    for iface in $(ls /sys/class/net/); do
        echo "Interface: $iface"
        ethtool $iface
        echo ""
    done
else
    echo "ethtool is not installed."
fi
echo "Your system's current NTP synchronization status is:"
if command -v timedatectl &> /dev/null; then
    timedatectl status | grep 'NTP synchronized'
else
    echo "timedatectl is not installed."
fi
echo "Your system's current power management settings are:"
if command -v tlp &> /dev/null; then
    sudo tlp-stat -s
else
    echo "TLP is not installed."
fi
echo "Your system's current Bluetooth devices are:"
if command -v bluetoothctl &> /dev/null; then
    bluetoothctl devices
else
    echo "Bluetooth is not installed."
fi
echo "Your system's current audio devices are:"
if command -v aplay &> /dev/null; then
    aplay -l
else
    echo "ALSA is not installed."
fi
echo "Your system's current video devices are:"
if command -v v4l2-ctl &> /dev/null; then
    v4l2-ctl --list-devices
else
    echo "v4l2-ctl is not installed."
fi
echo "Your system's current printers are:"
if command -v lpstat &> /dev/null; then
    lpstat -p
else
    echo "CUPS is not installed."
fi
echo "Your system's current scheduled tasks (at jobs) are:"
atq || echo "No scheduled at jobs found."
echo "Your system's current mounted filesystems are:"
findmnt || echo "No mounted filesystems found."
echo "Your system's current disk I/O statistics are:"
if command -v iostat &> /dev/null; then
    iostat
else
    echo "iostat is not installed."
fi
echo "Your system's current network statistics are:"
if command -v netstat &> /dev/null; then
    netstat -s
else
    echo "netstat is not installed."
fi
echo "Your system's current hardware information is:"
if command -v lshw &> /dev/null; then
    lshw -short
else
    echo "lshw is not installed."
fi
echo "Your system's current PCI devices are:"
if command -v lspci &> /dev/null; then
    lspci
else
    echo "lspci is not installed."
fi
echo "Your system's current USB devices are:"
if command -v lsusb &> /dev/null; then
    lsusb
else
    echo "lsusb is not installed."
fi
echo "Your system's current block devices are:"
if command -v lsblk &> /dev/null; then
    lsblk
else
    echo "lsblk is not installed."
fi
echo "Your system's current active services are:"
if command -v systemctl &> /dev/null; then
    systemctl list-units --type=service --state=running
else
    echo "systemctl is not installed."
fi
echo "Your system's current failed services are:"
if command -v systemctl &> /dev/null; then
    systemctl --failed
else
    echo "systemctl is not installed."
fi
echo "Your system's current recent failed login attempts are:"
if command -v journalctl &> /dev/null; then
    sudo journalctl -p err | grep 'Failed password' | tail -n 10
else
    echo "journalctl is not installed."
fi
echo "Your system's current kernel modules are:"
if command -v lsmod &> /dev/null; then
    lsmod
else
    echo "lsmod is not installed."
fi
echo "Your system's current udev rules are:"
if command -v udevadm &> /dev/null; then
    udevadm info --export-db | head -n 20
else
    echo "udevadm is not installed."
fi
echo "Your system's current sysctl settings are:"
if command -v sysctl &> /dev/null; then
    sysctl -a | head -n 20
else
    echo "sysctl is not installed."
fi
echo "Your system's current Docker containers are:"
if command -v docker &> /dev/null; then
    docker ps -a
else
    echo "Docker is not installed."
fi
echo "Your system's current Kubernetes pods are:"
if command -v kubectl &> /dev/null; then
    kubectl get pods --all-namespaces
else
    echo "kubectl is not installed."
fi
echo "Your system's current virtual machines are:"
if command -v virsh &> /dev/null; then
    virsh list --all
else
    echo "libvirt is not installed."
fi
echo "Your system's current users and their last login times are:"
if command -v lastlog &> /dev/null; then
    lastlog | head -n 10
else
    echo "lastlog is not installed."
fi
echo "Your system's current sudoers are:"
if [ -f /etc/sudoers ]; then
    sudo cat /etc/sudoers || echo "No sudoers file found."
else
    echo "No sudoers file found."
fi
echo "Your system's current SSH configuration is:"
if [ -f /etc/ssh/sshd_config ]; then
    cat /etc/ssh/sshd_config | grep -v '^#' | grep -v '^$' || echo "No SSH configuration found."
else
    echo "No SSH configuration found."
fi
echo "Your system's current firewall rules are:"
if command -v iptables &> /dev/null; then
    sudo iptables -L
else
    echo "iptables is not installed."
fi
echo "Your system's current fail2ban status is:"
if command -v fail2ban-client &> /dev/null; then
    sudo fail2ban-client status
else
    echo "fail2ban is not installed."
fi
echo "Your system's current audit logs are:"
if command -v ausearch &> /dev/null; then
    sudo ausearch -m USER_LOGIN -ts today | tail -n 10
else
    echo "auditd is not installed."
fi
echo "Thank you for using this script, $name! Have a great day! 🌟