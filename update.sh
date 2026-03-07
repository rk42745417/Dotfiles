#!/usr/bin/env bash

source variables

overwrite_cp() {
    if [[ "$#" -ne 2 ]]; then
        echo "error calling overwrite_cp: there should be two parameters"
    fi
    rm -rf "$2"
    cp -r "$1" "$2"
}

for d in $DIRECTORIES; do
	if [ ! -d "$d" ]; then
		mkdir "$d"
	fi
done

echo "Updating flies under ~"
for f in $FILES; do
	cp "$HOME/.$f" "$f"
done

echo "Updating files under ~/.newsboat"
for f in $NEWSBOAT_FILES; do
	cp "$HOME/.newsboat/$f" "newsboat/$f"
done

echo "Updating files under ~/.config"
for f in $CONFIG_FILES; do
    overwrite_cp "$HOME/.config/$f" "$f"
done

echo "Updating files in ~/.bin"
overwrite_cp "$HOME/.bin" "bin"

echo "Updating files in ~/.ssh"
cp "$HOME/.ssh/config" "ssh/config"
overwrite_cp "$HOME/.ssh/config.d" "ssh/config.d"
