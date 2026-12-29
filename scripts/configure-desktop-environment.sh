#!/usr/bin/env bash
set -e -o pipefail

DEVICE=""
SCRIPT_DIR="$(dirname "$(realpath "$0")")"
USERNAME=""

# help message
for ARGUMENT in "$@"; do
    if [ "$ARGUMENT" == "-h" ] || [ "$ARGUMENT" == "--help" ]; then
        echo "usage: $(basename "$0") [ARGUMENT]"
        echo "Configure default Niri and Noctalia settings."
        echo "ARGUMENT can be"
        echo "    --device DEVICE The device name."
        echo "    --user USER The username of the user."
        exit
    fi
done

# check arguments
while [[ -n "$1" ]]; do
    if [[ "$1" == "--device" ]]; then
        shift
        DEVICE="$1"
    elif [[ "$1" == "--user" ]]; then
        shift
        USERNAME="$1"
    else
        echo "Unknown argument: \"$1\""
        exit 1
    fi
    shift
done

USER_HOME="/home/${USERNAME}"
if [[ "$USERNAME" == "root" ]]; then
    USER_HOME="/root"
fi

"${SCRIPT_DIR}/device-run-command.sh" --device "$DEVICE" --command \
    "mkdir --parents '${USER_HOME}/.config/'{luciole,noctalia/palettes} \
    && curl --silent --location --output '${USER_HOME}/.config/luciole/config.toml' \
    https://github.com/mbT-Infrastructure/template-config-files/raw/refs/heads/main/debian/luciole/config.toml \
    && curl --silent --location --output '${USER_HOME}/.config/noctalia/palettes/mbT.json' \
    https://github.com/mbT-Infrastructure/template-config-files/raw/refs/heads/main/debian/noctalia/palettes/mbT.json \
    && curl --silent --location --output '${USER_HOME}/.config/noctalia/config.toml' \
    https://github.com/mbT-Infrastructure/template-config-files/raw/refs/heads/main/debian/noctalia/config.toml"
