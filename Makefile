SERVICE ?= home-lab.target
.DEFAULT_GOAL := status
.PHONY: status install validate apply start stop restart logs health update
status:
	@systemctl --user is-active home-lab.target lab-edge.target books-pod
	@podman ps --pod
validate:
	@QUADLET_UNIT_DIRS=$(CURDIR)/quadlet /usr/libexec/podman/quadlet --user --dryrun >/dev/null
install: validate
	@bash scripts/install.sh
	@install -m 644 quadlet/edge/routes.yml configs/traefik/dynamic/lab.yml
	@systemctl --user enable home-lab.target
start stop restart:
	systemctl --user $@ $(SERVICE)
apply: install
	@test "$(SERVICE)" != home-lab.target || (echo "Indica SERVICE per evitare un riavvio globale"; exit 1)
	systemctl --user restart $(SERVICE)
logs:
	journalctl --user -u $(SERVICE) -f
health:
	@bash scripts/check.sh
update:
	@test -f quadlet/*/$(SERVICE).container
	podman pull "$$(sed -n 's/^Image=//p' quadlet/*/$(SERVICE).container)"
	systemctl --user restart $(SERVICE)
