#!/usr/bin/env bash
# 一键把工厂发来的任意格式视频（.mov/.avi/.mkv/.webm/微信视频）转成网页通用静音循环 H.264 MP4 + 封面图
# 用法：bash convert_factory_video.sh 输入视频.mov 输出名(不含后缀) [截取秒数,默认12]

set -e
INPUT="$1"
OUT_NAME="${2:-factory-demo}"
DUR="${3:-12}"
FFMPEG="${FFMPEG:-/Users/cheseyummy/.local/bin/ffmpeg}"

if [ -z "$INPUT" ] || [ ! -f "$INPUT" ]; then
  echo "用法: bash convert_factory_video.sh <源视频路径> <输出名称> [截取秒数,默认12]"
  exit 1
fi

DIR="$(cd "$(dirname "$0")" && pwd)/assets"
mkdir -p "$DIR"

"$FFMPEG" -y -i "$INPUT" -t "$DUR" \
  -vf "scale=960:-2" -an \
  -c:v libx264 -preset medium -crf 25 \
  -pix_fmt yuv420p -movflags +faststart \
  "$DIR/${OUT_NAME}.mp4"

"$FFMPEG" -y -i "$DIR/${OUT_NAME}.mp4" -vframes 1 -q:v 4 "$DIR/${OUT_NAME}-poster.jpg"

echo "✅ 转换完成:"
ls -lh "$DIR/${OUT_NAME}.mp4" "$DIR/${OUT_NAME}-poster.jpg"
