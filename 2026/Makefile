NOTICE_A5_TEX := posters/anniversary_notice_a5.tex
NOTICE_A5_PDF := posters/anniversary_notice_a5.pdf
NOTICE_A5_PNG := posters/anniversary_notice_a5.png
ENGINE := xelatex
ENGINE_FLAGS := -interaction=nonstopmode -halt-on-error

.PHONY: all notice-a5 notice-a5-png clean

all: notice-a5

notice-a5: $(NOTICE_A5_PDF)

notice-a5-png: $(NOTICE_A5_PNG)

$(NOTICE_A5_PDF): $(NOTICE_A5_TEX)
	@echo "Building A5 notice with $(ENGINE)…"
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<

$(NOTICE_A5_PNG): $(NOTICE_A5_PDF)
	@echo "Converting A5 notice PDF to PNG (2000px wide, for WhatsApp)…"
	magick -density 300 $< -background white -flatten -resize 2000x -quality 100 $@

clean:
	@rm -f posters/*.aux posters/*.log posters/*.out posters/*.toc
	@rm -f $(NOTICE_A5_PDF) $(NOTICE_A5_PNG)
