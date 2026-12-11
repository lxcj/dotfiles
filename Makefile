.PHONY: all symlinks install git

CONFIG_DIRS := bat fish helix mise nvim tealdeer tmux

all: symlinks install

symlinks:
	@echo "==> Creating symlinks..."
	@mkdir -p "$(HOME)/.config"
	@for dir in $(CONFIG_DIRS); do \
		ln -sfnT "$(CURDIR)/$$dir" "$(HOME)/.config/$$dir"; \
	done

install:
	@echo "==> Installing packages..."
	sudo pacman -S --needed - < packages.txt
	mise install
	@echo "==> Updating caches..."
	tldr --update
	bat cache --build

git:
	git config --global init.defaultBranch main
	@read -r -p "Enter Git username: " username; \
	read -r -p "Enter Git email: " email; \
	git config --global user.name "$$username"; \
	git config --global user.email "$$email"

