NOTICE_A5_TEX := posters/anniversary_notice_a5.tex
NOTICE_A5_PDF := posters/anniversary_notice_a5.pdf
ENGINE := xelatex
ENGINE_FLAGS := -interaction=nonstopmode -halt-on-error

.PHONY: all notice-a5 clean

all: notice-a5

notice-a5: $(NOTICE_A5_PDF)

$(NOTICE_A5_PDF): $(NOTICE_A5_TEX)
	@echo "Building A5 notice with $(ENGINE)…"
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<

clean:
	@rm -f posters/*.aux posters/*.log posters/*.out posters/*.toc
	@rm -f $(NOTICE_A5_PDF)
