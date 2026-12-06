#!/bin/bash
cat /etc/hosts | grep -v '^#' | while read ip nume rest; do
if [ -z "$nume" ]; then
continue
fi
ip_dns=$(nslookup $nume | grep Address  | tail -1 | awk '{print $2}')
if [ "$ip" != "$ip_dns" ]; then
echo "Bogus IP for $nume in /etc/hosts!"
fi
done

