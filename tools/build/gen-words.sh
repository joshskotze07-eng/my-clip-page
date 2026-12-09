#!/bin/sh
# usage: gen-words.sh SRT OFFSET FROM TO [FIXES_TSV] > words.tsv
# Turns a whisper word SRT (max_len=1) into "source_time<TAB>word" lines.
# - Words that share a start time are spread over the group by length,
#   so every word gets its own time.
# - Every start is pushed 0.15s later, so no caption shows before its word.
# - FIXES_TSV: "index<TAB>new text" (index as numbered from FROM); an empty
#   new text drops the word.
awk -v off="$2" -v from="$3" -v to="$4" -v fixes="${5:-/dev/null}" '
function sec(s,  t){ split(s,t,/[:,]/); return t[1]*3600+t[2]*60+t[3]+t[4]/1000+off }
BEGIN{ while((getline l < fixes)>0){ split(l,f,"\t"); FIX[f[1]]=f[2]; HAS[f[1]]=1 } RS=""; FS="\n" }
{ split($2,a," --> "); s=sec(a[1]); e=sec(a[2]); if(s<from-0.01||s>=to) next; n++; S[n]=s; E[n]=e; W[n]=$3 }
END{
 i=1
 while(i<=n){ j=i; while(j<n && S[j+1]-S[i]<0.01) j++
   if(j>i){ tot=0; for(k=i;k<=j;k++) tot+=length(W[k])+2; t=S[i]; span=E[j]-S[i]
     for(k=i;k<=j;k++){ S[k]=t; t+=span*(length(W[k])+2)/tot } }
   i=j+1 }
 last=-1
 for(k=1;k<=n;k++){ w=W[k]; if(k in HAS) w=FIX[k]; if(w=="") continue
   t=S[k]+0.15; if(t<last+0.1) t=last+0.1; last=t; printf "%.3f\t%s\n", t, w }
}' "$1"
