#!/usr/bin/env bash
set -e

DEVICE=""
SCRIPT_DIR="$(dirname "$(realpath "$0")")"
USERNAME=""

# help message
for ARGUMENT in "$@"; do
    if [ "$ARGUMENT" == "-h" ] || [ "$ARGUMENT" == "--help" ]; then
        echo "usage: $(basename "$0") [ARGUMENT]"
        echo "Configure default VS Code settings."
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

"${SCRIPT_DIR}/configure-apps.sh" --device "$DEVICE" --user "$USERNAME" --apps VSCode --config \
    "https://raw.githubusercontent.com/mbT-Infrastructure/template-config-files/main/debian/\
vs-code/vs-code.cfg"

"${SCRIPT_DIR}/device-run-command.sh" --device "$DEVICE" --command \
    "mkdir --parents '${USER_HOME}/.config/Code/User/' \
    && curl --silent --location --output '${USER_HOME}/.config/Code/User/keybindings.json' \
    https://github.com/mbT-Infrastructure/template-config-files/raw/refs/heads/main/debian/vs-code/keybindings.json"
