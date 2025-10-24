#!/bin/bash

merge_extensions() {
	(
		shopt -s nullglob
		dest="/app/helium/extensions/$1"
		mkdir -p "${dest}"
		for ext in "/app/helium/${1%/*}/$1/"*; do
			ln -s "${ext}" "${dest}"
		done
	)
}

if [[ ! -f "/app/helium/extensions/no-mount-stamp" ]]; then
	# Merge all legacy extension points if the symlinks
	# had a tmpfs mounted over them.
	merge_extensions "native-messaging-hosts"
	merge_extensions "policies/managed"
	merge_extensions "policies/recommended"
fi

export HELIUM_DESKTOP=net.imput.helium.desktop

exec cobalt "$@"
