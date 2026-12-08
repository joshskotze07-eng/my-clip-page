#!/bin/sh
# usage: render.sh NAME START DUR ZOOM_FROM ZOOM_TO OUTFILE
FF="/c/Users/joshs/AppData/Local/Microsoft/WinGet/Packages/Gyan.FFmpeg_Microsoft.Winget.Source_8wekyb3d8bbwe/ffmpeg-9.1-full_build/bin/ffmpeg.exe"
fo=$(awk -v d="$3" 'BEGIN{printf "%.2f", d-0.25}')
"$FF" -v error -y -ss $2 -t $3 -i long-form/lazarbeam-testing-everything.mp4 -filter_complex "[0:v]fps=30,split[a][b];[a]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=30:3,eq=brightness=-0.15[bg];[b]zoompan=z='if(between(it,$4,$5),min(pzoom+0.012,1.35),max(pzoom-0.02,1))':d=1:x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':s=1080x608:fps=30[fg];[bg][fg]overlay=0:656,ass=tools/build/$1.ass[v]" -map "[v]" -map 0:a -af "afade=t=in:d=0.08,afade=t=out:st=$fo:d=0.25" -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p -c:a aac -b:a 160k -movflags +faststart "finished/$6"
echo "$6 exit $?"
