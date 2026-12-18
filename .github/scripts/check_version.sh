#!/usr/bin/env bash
# Shell script to check if a version (given as input) is a valid tag
# 'epoch-X.Y.Z' for https://github.com/pop-os/cosmic-epoch/ repository

set -eu

if [ "$#" -lt 1 ]; then
	echo "ERROR: no version defined as input"
	exit 1
fi

VERSION="$1"

if [[ ! "${VERSION}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
	echo "::error::'${VERSION}' is not a valid format X.Y.Z (int) for version."
	exit 1
else
	# Get tags from cosmic-epoch repository
	TAGS=$(git ls-remote --tags --refs https://github.com/pop-os/cosmic-epoch/ |
		sed -n 's|.*refs/tags/epoch-||p' |
		grep -E '^[0-9]+\.[0-9]+\.[0-9]+$')

	# Check if version is a valid tag for cosmic-epoch repository
	if printf '%s\n' "${TAGS}" | grep -Fxq "${VERSION}"; then
		echo "::notice::Build COSMIC version Epoch ${VERSION}"
	else
		echo "::error::'epoch-${VERSION}' is not a valid tag in COSMIC Epoch repository (https://github.com/pop-os/cosmic-epoch/tags)"
		exit 1
	fi
fi
