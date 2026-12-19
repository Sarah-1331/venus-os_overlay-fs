#!/bin/bash
#
# MIT License
#
# Copyright (c) 2024 github.com/mr-manuel
#
# Version: 0.0.1 (20241128)

# Accept --yes when called by another installer that has already confirmed
# removal. Running this script directly remains interactive by default.
case "${1:-}" in
    "")
        AUTO_CONFIRM=0
        ;;
    --yes|-y|--non-interactive)
        AUTO_CONFIRM=1
        ;;
    *)
        echo "Usage: $0 [--yes]"
        exit 2
        ;;
esac

# Disable app before removing its installation and overlay data.
bash /data/apps/overlay-fs/disable.sh

if [ "$AUTO_CONFIRM" = "1" ]; then
    response="y"
else
    read -r -p "Do you want to delete the overlay-fs app and all overlay data in \"/data/apps/overlay-fs\"? If unsure, just press enter. [y/N] " response
    echo
fi

response=${response,,} # tolower
if [[ $response =~ ^([yY][eE][sS]|[yY])$ ]]; then
    rm -rf /data/apps/overlay-fs
    echo "The directory \"/data/apps/overlay-fs\" was removed."
else
    echo "The overlay-fs installation and data were kept."
fi

echo "The overlay-fs app was uninstalled. Restart affected Venus OS services to apply the changes."
echo
