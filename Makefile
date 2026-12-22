DOTPATH    := $(realpath $(dir $(lastword $(MAKEFILE_LIST))))
CANDIDATES := $(wildcard .??*)
EXCLUSIONS := .DS_Store .git .gitmodules .travis.yml .gitignore .config .ai
DOTFILES   := $(filter-out $(EXCLUSIONS), $(CANDIDATES))
CONFIGCANDIDATES := $(wildcard .config/*)
CONFIGDOTS := $(filter-out $(EXCLUSIONS), $(CONFIGCANDIDATES))

.DEFAULT_GOAL := help

all:

list: ## Show dot files in this repo
	@$(foreach val, $(DOTFILES), /bin/ls -dF $(val);)
	@$(foreach val, $(CONFIGDOTS), /bin/ls -dF $(val);)

deploy: ## Create symlink to home directory
	@echo '==> Start to deploy dotfiles to home directory.'
	@echo ''
	@$(foreach val, $(DOTFILES), ln -sfnv $(abspath $(val)) $(HOME)/$(val);)
	@mkdir -p $(HOME)/.config
	@$(foreach val, $(CONFIGDOTS), ln -sfnv $(abspath $(val)) $(HOME)/$(val);)

init: ## Setup environment settings
	@DOTPATH=$(DOTPATH) bash $(DOTPATH)/dependencies/install.sh

test: ## Syntax-check the zsh files
	@status=0; for f in .zshrc .zshenv $$(git ls-files '*.zsh'); do zsh -n "$$f" || status=1; done; exit $$status

update: ## Fetch changes for this repo
	git pull origin master
	git submodule init
	git submodule update
	git submodule foreach git pull origin master

install: update deploy init ## Run make update, deploy, init
	@exec $$SHELL

clean: ## Remove the symlinks that point into this repo
	@for f in $(DOTFILES) $(CONFIGDOTS); do \
		if [ "$$(readlink "$(HOME)/$$f")" = "$(DOTPATH)/$$f" ]; then rm -v "$(HOME)/$$f"; fi; \
	done

help: ## Self-documented Makefile
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| sort \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'
