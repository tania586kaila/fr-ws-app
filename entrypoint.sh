#!/bin/sh
set -e
PORT="${PORT:-8080}"
: "${UUID:?UUID env required}"
: "${WS_PATH:?WS_PATH env required}"
sed -e "s/__PORT__/${PORT}/g" -e "s/__UUID__/${UUID}/g" -e "s|__WSPATH__|${WS_PATH}|g" \
  /usr/local/xray/config.json.tpl > /usr/local/xray/config.json
exec /usr/local/xray/xray run -config /usr/local/xray/config.json
