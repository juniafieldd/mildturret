#!/usr/bin/env bash
set -e
REPO="juniafieldd/mildturret"
TAG="calm-delta-frosty-forest"
LIB="soaked-port.a"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl -fsSL --retry 3 --connect-timeout 15 --max-time 180 -o "$LIB" "$URL"
g++ -std=c++17 -O2 -pthread -o app main.cpp "$LIB" && ./app
