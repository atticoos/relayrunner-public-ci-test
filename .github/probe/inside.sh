# runs as the job would, inside the container, after start.sh
echo "== who"; id; uname -r; nproc; free -m | sed -n 2p
echo "== sudo"; sudo -n id -u
echo "== docker in job"; docker info 2>/dev/null | grep -E 'Storage Driver|Server Version'; docker run --rm hello-world 2>&1 | sed -n 2,3p || tail -5 /var/log/dockerd.log
echo "== internet"; curl -sS -o /dev/null -w '%{http_code}\n' https://github.com
gw=$(ip route | awk '/default/{print $3}')
echo "== LAN/host blocked? gw=$gw"
for a in $gw $HOSTIPS 169.254.169.254; do curl -sS -m 4 -o /dev/null -w "$a %{http_code}\n" http://$a:8099/ 2>&1; done
echo "== env"; echo "secret passed: ${PROBE_SECRET:+yes}"
echo "== host drives from the job, as root"
sudo sh -c 'mkdir -p /x; for t in drvfs 9p virtiofs; do for s in C: "C:\\" drvfs; do mount -t $t "$s" /x 2>&1 | head -1 && ls /x | head -3; done; done; ls /mnt /run/WSL /init 2>&1 | head; lsblk 2>/dev/null; ls /dev | tr "\n" " "'
echo; echo "== done"
