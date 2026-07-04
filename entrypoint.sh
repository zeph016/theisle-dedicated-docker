#!/bin/bash
set -e

SERVER_DIR="/server"
CONFIG_SRC="/config"
CONFIG_DST="$SERVER_DIR/TheIsle/Saved/Config/LinuxServer"

BRANCH="${BRANCH:-evrima}"
AUTO_UPDATE="${AUTO_UPDATE:-true}"
VALIDATE="${VALIDATE:-true}"
SERVER_ARGS="${SERVER_ARGS:--Port=7777 -QueryPort=27015 -log}"

echo "==== The Isle EVRIMA Dedicated Server ===="
echo "Branch: $BRANCH"
echo "Auto update: $AUTO_UPDATE"
echo "Server args: $SERVER_ARGS"

mkdir -p "$SERVER_DIR" "$CONFIG_SRC" "$CONFIG_DST" /logs

chown -R 1000:1000 "$SERVER_DIR" /logs 2>/dev/null || true

if [ "$AUTO_UPDATE" = "true" ] || [ ! -f "$SERVER_DIR/TheIsleServer.sh" ]; then
  echo "Installing/updating server..."

  if [ "$VALIDATE" = "true" ]; then
    VALIDATE_ARG="validate"
  else
    VALIDATE_ARG=""
  fi

  gosu steam steamcmd.sh \
    +force_install_dir "$SERVER_DIR" \
    +login anonymous \
    +app_update 412680 -beta "$BRANCH" $VALIDATE_ARG \
    +quit
fi

mkdir -p "$CONFIG_DST"

echo "Copying config files..."
cp "$CONFIG_SRC/Game.ini" "$CONFIG_DST/Game.ini"
cp "$CONFIG_SRC/Engine.ini" "$CONFIG_DST/Engine.ini"
chown -R 1000:1000 "$CONFIG_DST" 2>/dev/null || true

chmod +x "$SERVER_DIR/TheIsleServer.sh" 2>/dev/null || true
chmod +x "$SERVER_DIR/TheIsle/Binaries/Linux/TheIsleServer-Linux-Shipping" 2>/dev/null || true

echo "Launching The Isle as steam user..."
cd "$SERVER_DIR"
exec gosu steam ./TheIsleServer.sh $SERVER_ARGS
