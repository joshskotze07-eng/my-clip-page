#!/bin/sh
# usage: words.sh SRT OFFSET START END  -> prints "clip_time<TAB>word" for words inside START..END (source seconds)
awk -v off="$2" -v s="$3" -v e="$4" 'BEGIN{RS="";FS="\n"}
{ split($2,a," --> "); split(a[1],t,/[:,]/); sec=t[1]*3600+t[2]*60+t[3]+t[4]/1000+off;
  w=$3; if (sec>=s-0.05 && sec<e) printf "%.3f\t%s\n", sec-s, w }' "$1"
