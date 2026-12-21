INSTALL_DIR ?= $(HOME)/.local/bin

.PHONY: install

install:
	GOBIN="$(INSTALL_DIR)" go install .
