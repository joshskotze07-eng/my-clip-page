#!/bin/sh
# usage: ass.sh WORDS_TSV TITLE DURATION ICONS_TSV > out.ass
awk -F'\t' -v title="$2" -v dur="$3" '
function ts(x,  h,m,s){ if(x<0)x=0; h=int(x/3600); m=int((x-h*3600)/60); s=x-h*3600-m*60; return sprintf("%d:%02d:%05.2f",h,m,s) }
BEGIN{ b=sprintf("%c",92)
 print "[Script Info]"; print "ScriptType: v4.00+"; print "PlayResX: 1080"; print "PlayResY: 1920"; print "WrapStyle: 2"; print ""
 print "[V4+ Styles]"
 print "Format: Name, Fontname, Fontsize, PrimaryColour, SecondaryColour, OutlineColour, BackColour, Bold, Italic, Underline, StrikeOut, ScaleX, ScaleY, Spacing, Angle, BorderStyle, Outline, Shadow, Alignment, MarginL, MarginR, MarginV, Encoding"
 print "Style: Word,Arial Black,110,&H00FFFFFF,&H00FFFFFF,&H00000000,&H64000000,-1,0,0,0,100,100,0,0,1,9,4,2,60,60,330,1"
 print "Style: Title,Arial Black,64,&H00FFFFFF,&H00FFFFFF,&H00000000,&H64000000,-1,0,0,0,100,100,0,0,1,7,3,8,70,70,250,1"
 print "Style: Icon,Segoe UI Emoji,170,&H00FFFFFF,&H00FFFFFF,&H00000000,&H00000000,0,0,0,0,100,100,0,0,1,6,0,5,0,0,0,1"
 print ""; print "[Events]"
 print "Format: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text"
 print "Dialogue: 1," ts(0) "," ts(3.0) ",Title,,0,0,0,,{" b "fad(0,250)}" title
}
FNR==NR { n++; T[n]=$1+0; W[n]=$2; next }
{ print "Dialogue: 2," ts($1) "," ts($2) ",Icon,,0,0,0,,{" b "pos(880,430)" b "c&H" $4 "&" b "fscx40" b "fscy40" b "t(0,180," b "fscx100" b "fscy100)}" $3 }
END{
 for(i=1;i<=n;i++){ if(W[i]=="") continue; st=T[i]; en=(i<n)?T[i+1]:st+0.8; if(en-st>1.0) en=st+1.0; if(en>dur) en=dur;
   print "Dialogue: 3," ts(st) "," ts(en) ",Word,,0,0,0,,{" b "fscx115" b "fscy115" b "t(0,90," b "fscx100" b "fscy100)}" W[i] }
}' "$1" "$4"
