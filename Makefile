SERVICE ?= home-lab.target
.DEFAULT_GOAL := status
.PHONY: status install validate apply start stop restart logs health update
status:
	@systemctl --user is-active home-lab.target lab-edge.target books-pod
	@podman ps --pod
validate:
	@QUADLET_UNIT_DIRS=$(CURDIR)/quadlet /usr/libexec/podman/quadlet --user --dryrun >/dev/null
install: validate
	@ln -sfn -t $(HOME)/.config/containers/systemd $(abspath $(wildcard quadlet/*/*.container quadlet/*/*.pod))
	@ln -sfn -t $(HOME)/.config/systemd/user $(abspath $(wildcard quadlet/systemd/*.target))
	@systemctl --user daemon-reload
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
	@systemctl --user is-active --quiet $(addsuffix .service,$(basename $(notdir $(wildcard quadlet/*/*.container))))
	@echo "Tutte le unit dei container sono attive"
update:
	@test -f quadlet/*/$(SERVICE).container
	podman pull "$$(sed -n 's/^Image=//p' quadlet/*/$(SERVICE).container)"
	systemctl --user restart $(SERVICE)
