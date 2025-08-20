REPO_DIR := $(shell pwd)
BIN_DIR := /usr/local/bin

install:
	@echo "Installing ai-helper..."
	ln -sf $(REPO_DIR)/scripts/ai-helper $(BIN_DIR)/ai-helper
	sudo mkdir -p /etc/profile.d
	@echo "export AI_HELPER_HOME=$(REPO_DIR)" | sudo tee /etc/profile.d/ai-helper.sh >/dev/null
	@echo "Done! You can now run 'ai-helper'. Restart your shell to load AI_HELPER_HOME."

uninstall:
	@echo "Uninstalling ai-helper..."
	rm -f $(BIN_DIR)/ai-helper
	sudo rm -f /etc/profile.d/ai-helper.sh
	@echo "Done!"

help:
	@echo "Available commands:"
	@echo "  make install    Install ai-helper (symlinks to your repo, live updates)"
	@echo "  make uninstall  Remove ai-helper"
	@echo "  make help       Show this help message"
