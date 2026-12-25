.POSIX:
PHONY := all
.DEFAULT_GOAL := all

BENCH_MAX_RUNS ?= 1000
BENCH_THEMES := neopywal catppuccin tokyonight
BENCH_ROOT_PLUGINS := /tmp/neopywal_hyperfine/plugins
BENCH_LAZY_PATH := $(BENCH_ROOT_PLUGINS)/lazy.nvim
BENCH_TARGETS := $(BENCH_THEMES:%=bench-%)

PANVIMDOC_DIR := /tmp/neopywal_panvimdoc
DOCS_MD_FILES := $(shell find ./docs -type f -name '*.md' 2>/dev/null)
DOCS_TXT_FILES := $(patsubst %.md,./doc/%.txt,$(notdir $(DOCS_MD_FILES)))

PHONY += clean
clean:
	rm -rf /tmp/neopywal_minit
	rm -rf "$(CURDIR)/.repro"
	rm -rf "$(BENCH_ROOT_PLUGINS)"

PHONY += minit
minit:
	@nvim -u "$(CURDIR)/tests/minit.lua"

PHONY += test
test:
	@nvim -V1 -v
	@mkdir -p "$${HOME}/.cache/wal/"
	@cp $(CURDIR)/tests/colors-wal.vim "$${HOME}/.cache/wal/"
	@nvim --headless -u tests/lazy.lua +q
	@nvim --headless --noplugin -u tests/plenary.lua -c "PlenaryBustedDirectory tests/ { minimal_init = './tests/plenary.lua', sequential = true }"
	@rm -rf "$(CURDIR)/.repro"

PHONY += bench bench-setup check-hyprfine $(BENCH_TARGETS)
check-hyperfine:
	@command -v hyperfine >/dev/null 2>&1 || { echo "ERROR: hyperfine was not found."; exit 1; }

bench-setup: check-hyprfine
	@rm -rf "$(BENCH_ROOT_PLUGINS)"
	@mkdir -pv "$(BENCH_ROOT_PLUGINS)"
	@[ ! -d "$(BENCH_LAZY_PATH)" ] && echo ":: Setting up lazy.nvim ..." && git clone --filter=blob:none https://github.com/folke/lazy.nvim.git "$(BENCH_LAZY_PATH)"
	@[ ! -d "$(BENCH_ROOT_PLUGINS)/catppuccin" ] && echo ":: Setting up catppuccin.nvim ..." && git clone 'https://github.com/catppuccin/nvim' "$(BENCH_ROOT_PLUGINS)/catppuccin"
	@[ ! -d "$(BENCH_ROOT_PLUGINS)/tokyonight.nvim" ] && echo ":: Setting up tokyonight.nvim ..." && git clone 'https://github.com/folke/tokyonight.nvim' "$(BENCH_ROOT_PLUGINS)/tokyonight.nvim"

bench: bench-setup $(BENCH_TARGETS)
	@echo ":: Benchmarking complete."
	@rm -rf "$(BENCH_ROOT_PLUGINS)"

$(BENCH_TARGETS): bench-setup
	@theme=$(patsubst bench-%,%,$@); \
	COLORSCHEME="$${theme}" hyperfine --style full \
		--warmup 5 \
		--runs "$(BENCH_MAX_RUNS)" \
		--command-name "$${theme} $(BENCH_MAX_RUNS) runs" \
		--prepare "nvim --headless +qa -u $(CURDIR)/tests/hyperfine.lua" \
		"nvim --headless +qa -u $(CURDIR)/tests/hyperfine.lua"

PHONY += docs
docs: ./doc/neopywal.txt $(DOCS_TXT_FILES)
	@echo "Generating helptags ..."
	@nvim --headless \
		-c 'helptags ./doc' \
		-c 'quit'
	@echo "Helptags generated. Documentation build completed successfully."
	rm -rf $(PANVIMDOC_DIR)
	git add "$(CURDIR)/doc/"
	! eval git diff --cached --quiet -- "$(CURDIR)/doc/" && git commit -m 'docs(build): auto generate vimdocs' -- "$(CURDIR)/doc"

PHONY += ./doc
./doc:
	rm -rf "$(CURDIR)/doc"
	mkdir -p "$(CURDIR)/doc"

PHONY += $(PANVIMDOC_DIR)
$(PANVIMDOC_DIR):
	@echo 'Setting up panvimdoc ...'
	@rm -rf $(PANVIMDOC_DIR)
	git clone https://github.com/kdheepak/panvimdoc $(PANVIMDOC_DIR)

PHONY += ./doc/neopywal.txt
./doc/neopywal.txt: ./README.md | $(PANVIMDOC_DIR) ./doc
	@echo "Generating $@ from $<"
	@bash $(PANVIMDOC_DIR)/panvimdoc.sh \
		--project-name 'neopywal' \
		--input-file $< \
		--toc true \
		--demojify true \
		--treesitter true \
		--vim-version "nvim >= 0.8.0" \
		--description '(Neo)pywal for (Neo)vim'
	sed "s/\*neopywal.txt\*/\*neopywal\*/g" $@ > $@.tmp; \
	mv -vf $@.tmp $@

define make-doc-rule
PHONY += ./doc/$(notdir $(basename $(1))).txt
./doc/$(notdir $(basename $(1))).txt: $(1) | $(PANVIMDOC_DIR) ./doc
	@echo "Generating $$@ from $$<"
	@file="$$<"; \
	section=$$$$(basename "$$$${file}" .md); \
	desc="$$$$(basename "$$$${file%.md}" | sed 's/-/ /g; s/[^ ]*/\u&/g')"; \
	bash $(PANVIMDOC_DIR)/panvimdoc.sh \
		--toc false \
		--demojify true \
		--treesitter true \
		--shift-heading-level-by -1 \
		--input-file "$$$${file}" \
		--project-name "$$$${section}" \
		--description "$$$${desc}" \
		--vim-version "nvim >= 0.8.0"; \
	sed "s/\*$$$${section}.txt\*/\*$$$${section}\*/g" $$@ > $$@.tmp; \
	mv -vf $$@.tmp $$@
endef
$(foreach f,$(DOCS_MD_FILES),$(eval $(call make-doc-rule,$(f))))

.PHONY: $(PHONY)
