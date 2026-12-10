.PHONY: stow install git

all: stow install

stow:
	stow --restow git fish bat helix tmux mise tealdeer neovim

install:
	yay -S --needed - < packages.txt
	mise install
	tldr --update
	bat cache --build

git:
	git config --global init.defaultBranch main
	@read -r -p "Enter Git username: " username; \
	read -r -p "Enter Git email: " email; \
	git config --global user.name "$$username"; \
	git config --global user.email "$$email"

