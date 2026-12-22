#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../site/assets"

download_thumbnail() {
  local name=$1 id=$2 quality
  if [[ -s "$name.jpg" ]]; then return; fi
  for quality in maxresdefault hqdefault; do
    if curl --fail --silent --show-error --max-time 20 --retry 2 \
      "https://i.ytimg.com/vi/$id/$quality.jpg" -o "$name.tmp" &&
      [[ $(file -b --mime-type "$name.tmp") == image/jpeg ]] &&
      [[ $(wc -c < "$name.tmp") -gt 3000 ]]; then
      mv "$name.tmp" "$name.jpg"
      return
    fi
  done
  echo "No valid thumbnail for $name" >&2
  return 1
}

download_thumbnail naatyam sp7V2sNG_7g
download_thumbnail wkmp lrnN79NH0RY
