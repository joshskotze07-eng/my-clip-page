#!/bin/sh
# usage: tools/build/clip.sh NAME   (run from the repo root)
# Reads tools/build/NAME/:
#   conf   shell vars: TITLE, ZOOM_FROM, ZOOM_TO (source seconds), BLUR_SUBS (0/1), OUT
#   segs   "start end mode" in source seconds; mode n = normal,
#          f = LazarBeam's side-by-side layout, cropped to his face (no split screen)
#   words  "source_time<TAB>word"
#   icons  "source_start<TAB>source_end<TAB>glyph<TAB>BBGGRR"
# Gaps between segments are cut. Times are mapped from the source to the clip.
FF="/c/Users/joshs/AppData/Local/Microsoft/WinGet/Packages/Gyan.FFmpeg_Microsoft.Winget.Source_8wekyb3d8bbwe/ffmpeg-9.1-full_build/bin/ffmpeg.exe"
D=tools/build/$1
. $D/conf
SEGS=$D/segs

# source time -> clip time ("-" if it falls in a cut gap; up to 0.3s early snaps forward)
map='function m(t,  i,o){ o=0; for(i=1;i<=ns;i++){ if(t>=A[i]-0.3 && t<B[i]){ if(t<A[i]) t=A[i]; return o+t-A[i] } o+=B[i]-A[i] } return "-" }
FNR==NR{ split($0,q," "); ns++; A[ns]=q[1]; B[ns]=q[2]; next }'

awk -F'\t' "$map"' { c=m($1); if(c!="-") printf "%.3f\t%s\n", c, $2 }' $SEGS $D/words > $D/words.clip
awk -F'\t' "$map"' { c=m($1); d=m($2); if(c!="-"){ if(d=="-") d=c+1.5; printf "%.3f\t%.3f\t%s\t%s\n", c, d, $3, $4 } }' $SEGS $D/icons > $D/icons.clip
DUR=$(awk '{d+=$2-$1} END{printf "%.3f", d}' $SEGS)
Z1=$(awk -v t=$ZOOM_FROM "$map"' END{print m(t)}' $SEGS /dev/null)
Z2=$(awk -v t=$ZOOM_TO "$map"' END{print m(t)}' $SEGS /dev/null)
sh tools/build/ass.sh $D/words.clip "$TITLE" $DUR $D/icons.clip > $D/clip.ass

T0=$(awk 'NR==1{print $1}' $SEGS)
LEN=$(awk -v t0=$T0 '{e=$2} END{printf "%.3f", e-t0+0.5}' $SEGS)
FG=$(awk -v t0=$T0 '{
  a=$1-t0; b=$2-t0; d=b-a; fo=d-0.03
  crop=($3=="f") ? ",crop=1150:647:0:80,scale=1920:1080,setsar=1" : ""
  printf "[0:v]trim=start=%.3f:end=%.3f,setpts=PTS-STARTPTS,fps=30%s[v%d];", a, b, crop, NR
  printf "[0:a]atrim=start=%.3f:end=%.3f,asetpts=PTS-STARTPTS,afade=t=in:d=0.02,afade=t=out:st=%.3f:d=0.03[a%d];", a, b, fo, NR
  L=L "[v" NR "][a" NR "]" }
  END{ printf "%sconcat=n=%d:v=1:a=1[cv][ca]", L, NR }' $SEGS)
if [ "$BLUR_SUBS" = 1 ]; then
  SUB=";[cv]split[cx][cy];[cy]crop=1920:125:0:892,boxblur=22:3[sb];[cx][sb]overlay=0:892[cs]"
else SUB=";[cv]null[cs]"; fi
ZE=$(awk -v z=$Z2 'BEGIN{printf "%.2f", z+0.6}')
FO=$(awk -v d=$DUR 'BEGIN{printf "%.3f", d-0.15}')
"$FF" -v error -y -ss $T0 -t $LEN -i long-form/lazarbeam-testing-everything.mp4 -filter_complex \
"$FG$SUB;[cs]split=3[a][b][c];\
[a]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=30:3,eq=brightness=-0.15[bg];\
[b]zoompan=z='if(between(it,$Z1,$Z2),min(pzoom+0.012,1.35),max(pzoom-0.02,1))':d=1:x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':s=1080x608:fps=30[zm];\
[c]crop=475:345:0:0,scale=267:194[cam];\
[zm][cam]overlay=0:0:enable='between(t,$Z1,$ZE)'[fg];\
[bg][fg]overlay=0:656,ass=$D/clip.ass[v];\
[ca]afade=t=out:st=$FO:d=0.15[aout]" \
 -map "[v]" -map "[aout]" -t $DUR -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p -c:a aac -b:a 160k -movflags +faststart "finished/$OUT"
echo "$OUT exit $? dur $DUR zoom $Z1-$Z2"
