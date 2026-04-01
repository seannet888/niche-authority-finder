#!/bin/bash
KEYWORD="$1"
ENGINE="${2:-baidu}"
case "$ENGINE" in
  baidu) URL="https://www.baidu.com/s?wd=$(echo "$KEYWORD" | sed 's/ /+/g')" ;;
  google) URL="https://www.google.com/search?q=$(echo "$KEYWORD" | sed 's/ /+/g')" ;;
  bing) URL="https://cn.bing.com/search?q=$(echo "$KEYWORD" | sed 's/ /+/g')" ;;
esac
curl -s -A "Mozilla/5.0" "$URL" | grep -oP "<title>\K[^<]+" | head -5
