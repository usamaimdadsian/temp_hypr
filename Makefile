SHELL := /bin/bash

ANSIBLE := ansible-playbook -i ansible/inventory/localhost.yml ansible/site.yml

.PHONY: bootstrap apply check

bootstrap:
	ansible-galaxy collection install -r ansible/requirements.yml

apply:
	$(ANSIBLE)

check:
	$(ANSIBLE) --check --diff
