.DEFAULT_GOAL := help

COMPOSE := /home/massimiliano/.local/bin/podman-compose -f docker-compose.yml -p docker-lab
UNIT := podman-docker-lab

.PHONY: help start run stop stop-unsafe restart reboot unsafe-reboot update unsafe-update status logs pass

help:
	@printf "%s\n" "make start    Start the stack (alias: run)" "make stop     Stop the stack" "make restart  Restart the stack and apply configuration (alias: reboot)" "make update   Pull images and restart the stack" "make status   Show service and container status" "make logs     Follow systemd logs" "make pass     Generate a random password"

start run:
	systemctl --user start $(UNIT)

stop stop-unsafe:
	systemctl --user stop $(UNIT)

restart reboot unsafe-reboot:
	systemctl --user restart $(UNIT)

update unsafe-update:
	$(COMPOSE) pull
	systemctl --user restart $(UNIT)

status:
	systemctl --user status $(UNIT) --no-pager
	$(COMPOSE) ps

logs:
	journalctl --user -u $(UNIT) -f

pass:
	openssl rand -base64 32
