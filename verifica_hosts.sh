#!/bin/bash

verifica(){
ip_dns=$(nslookup $1 $3 | grep Address | tail -1 | awk '{print $2}')
if [ "$2" != "$ip_dns" ]; then
echo "Bogus IP for $1 in /etc/hosts!"
fi
}

cat /etc/hosts | grep -v '^#' | while read ip nume rest; do
if [ -z "$nume" ]; then
continue
fi
verifica $nume $ip 8.8.8.8
done

echo "Bezea"
