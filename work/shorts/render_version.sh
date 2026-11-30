#!/usr/bin/env bash
# Construit et rend une version de relecture complète d'un short.
# Usage : render_version.sh <sN> <MOTCLE> <date AAAA-MM-JJ> <vN>
# Sorties : renders/<date>_<MOTCLE>_reel_<vN>_livraison.mp4, linkedin 4:5 (< 50 Mo), couvertures, copie 720p dans validation/review/.
set -uo pipefail
cd "$(dirname "$0")"; s=$1; kw=$2; day=$3; v=$4
d=$(cd ../../videos/shorts/$s && pwd); R=$(cd ../../videos/shorts/validation/review && pwd)
python3 build.py specs/$s.json "$d/assets/words.json" "$d" || { echo "BUILD_FAIL $s"; exit 1; }
./finalize.sh "$d" "$kw" "$day" "$v" > "/tmp/fin_${s}.log" 2>&1 || { echo "RENDER_FAIL $s"; exit 1; }
f=$d/renders/${day}_${kw}_reel_${v}.mp4
ffmpeg -v error -y -i "$f" -c:v libx264 -crf 21 -preset slow -pix_fmt yuv420p -c:a copy -movflags +faststart "${f%.mp4}_livraison.mp4"
ffmpeg -v error -y -i "$f" -vf scale=720:1280:flags=lanczos -c:v libx264 -preset slow -b:v 750k -maxrate 1000k -bufsize 2000k \
  -pix_fmt yuv420p -c:a aac -b:a 96k -movflags +faststart "$R/${s}_${v}.mp4"
l=$d/renders/${day}_${kw}_linkedin_${v}.mp4
if [ "$(stat -c%s "$l")" -gt 50000000 ]; then
  ffmpeg -v error -y -i "$l" -c:v libx264 -crf 21 -preset slow -pix_fmt yuv420p -c:a copy -movflags +faststart "$l.tmp.mp4" && mv "$l.tmp.mp4" "$l"; fi
rm -f "$f"
echo "DONE $s $v $(ffmpeg -i "${f%.mp4}_livraison.mp4" -af ebur128 -f null - 2>&1 | grep ' I:' | tail -1 | xargs)"
