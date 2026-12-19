#!/bin/bash
set -eu
cd "$(dirname "$0")/../quadlet"
QUADLET_UNIT_DIRS=$PWD /usr/libexec/podman/quadlet --user --dryrun >/dev/null
for f in */*.container */*.pod; do ln -sfn "$PWD/$f" ~/.config/containers/systemd/; done
for f in systemd/*.target systemd/*.service; do ln -sfn "$PWD/$f" ~/.config/systemd/user/; done
systemctl --user daemon-reload
