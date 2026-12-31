# Isolation check: root inside the VM, no inside firewall. What does the host side still stop?
id -u; nft flush ruleset 2>&1; iptables -F 2>&1 | head -2
gw=$(ip route | awk '/default/{print $3}'); ip route; cat /etc/resolv.conf
for a in $gw $HOSTIPS 169.254.169.254; do curl -sS -m 4 -o /dev/null -w "$a %{http_code}\n" http://$a:8099/ 2>&1; done
curl -sS -m 4 -o /dev/null -w 'metadata %{http_code}\n' -H Metadata:true 'http://169.254.169.254/metadata/instance?api-version=2021-02-01' 2>&1
touch /probe/x 2>&1; mount -o remount,rw /probe 2>&1; touch /probe/x 2>&1 && echo "WROTE to read-only host folder"
ls -la /probe | head; mount | grep -vE 'proc|sysfs|cgroup' | head; ls /dev | tr '\n' ' '
