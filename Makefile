SHELL := /bin/sh

STOW       ?= stow
TARGET     ?= $(HOME)
STOW_FLAGS ?= --no-folding -v

PACKAGES := \
	bin \
	bottom \
	fastfetch \
	fish \
	foot \
	gtk \
	hypr \
	mako \
	nwg-look \
	opencode \
	qt \
	rofi \
	thefuck \
	vscode \
	wallpapers \
	waybar \
	xdg-desktop-portal \
	xdg-user-dirs \
	xsettingsd

.DEFAULT_GOAL := help

.PHONY: help check-stow stow unstow restow adopt check list

help:
	@echo "Uso:"
	@echo "  make check    Simula el enlace con stow -n (no cambia nada)"
	@echo "  make stow     Crea los enlaces en $(TARGET)"
	@echo "  make unstow   Elimina los enlaces"
	@echo "  make restow   Rehace los enlaces"
	@echo "  make adopt    Adopta los archivos existentes en $(TARGET) (revisa git diff)"
	@echo "  make list     Lista los paquetes"
	@echo
	@echo "Paquetes: $(PACKAGES)"

check-stow:
	@command -v "$(STOW)" >/dev/null 2>&1 || { \
		echo "Error: GNU Stow no está instalado"; exit 1; }

stow: check-stow
	$(STOW) $(STOW_FLAGS) -t "$(TARGET)" $(PACKAGES)

unstow: check-stow
	$(STOW) $(STOW_FLAGS) -D -t "$(TARGET)" $(PACKAGES)

restow: check-stow
	$(STOW) $(STOW_FLAGS) -R -t "$(TARGET)" $(PACKAGES)

adopt: check-stow
	$(STOW) $(STOW_FLAGS) --adopt -t "$(TARGET)" $(PACKAGES)

check: check-stow
	$(STOW) $(STOW_FLAGS) -n -t "$(TARGET)" $(PACKAGES)

list:
	@printf '%s\n' $(PACKAGES)
