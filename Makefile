# Forwards targets to the selected anniversary year's Makefile.
# Usage: make notice-instagram-png            (uses default YEAR)
#        make YEAR=2026 notice-instagram-png
YEAR ?= 2025

.DEFAULT_GOAL := all

# Stop the catch-all rule below from trying to rebuild this Makefile.
Makefile: ;

%:
	@$(MAKE) -C $(YEAR) $@

all:
	@$(MAKE) -C $(YEAR) all
