#!/usr/bin/env bash
set -e -o pipefail

DEVICE=""
SCRIPT_DIR="$(dirname "$(realpath "$0")")"
TARGET=""

# help message
for ARGUMENT in "$@"; do
    if [ "$ARGUMENT" == "-h" ] || [ "$ARGUMENT" == "--help" ]; then
        echo "usage: $(basename "$0") [ARGUMENT]"
        echo "Set systemctl default target."
        echo "ARGUMENT can be"
        echo "    --device DEVICE The device name."
        echo "   --target TARGET The systemctl target name."
        exit
    fi
done

# check arguments
while [[ -n "$1" ]]; do
    if [[ "$1" == "--device" ]]; then
        shift
        DEVICE="$1"
    elif [[ "$1" == "--target" ]]; then
        shift
        TARGET="$1"
    else
        echo "Error: Unknown argument: \"$1\"" >&2
        exit 13
    fi
    shift
done


if [[ -z "$TARGET" ]]; then
    echo "Error: Missing systemctl target." >&2
    exit 15
fi

echo "Set systemctl default target to \"$TARGET\" on device \"$DEVICE\"."

"${SCRIPT_DIR}/device-run-command.sh" --device "$DEVICE" --command \
    "systemctl set-default '${TARGET}'"
