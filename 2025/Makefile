POSTER_TEX := posters/countdown_poster.tex
POSTER_PDF := posters/countdown_poster.pdf
NOTICE_TEX := posters/anniversary_notice.tex
NOTICE_A5_PDF := posters/anniversary_notice.pdf
NOTICE_A4_PDF := posters/anniversary_notice_a4.pdf
NOTICE_A4_SINGLE_SIDE_TEX := posters/anniversary_notice_a4_single_side.tex
NOTICE_A4_SINGLE_SIDE_PDF := posters/anniversary_notice_a4_single_side.pdf
NOTICE_COLOR_TEX := posters/anniversary_notice_color.tex
NOTICE_COLOR_A5_PDF := posters/anniversary_notice_color.pdf
NOTICE_COLOR_A4_PDF := posters/anniversary_notice_color_a4.pdf
NOTICE_INSTAGRAM_TEX := posters/anniversary_notice_instagram.tex
NOTICE_INSTAGRAM_PDF := posters/anniversary_notice_instagram.pdf
NOTICE_INSTAGRAM_PNG := posters/anniversary_notice_instagram.png
NOTICE_INSTAGRAM_BG2_TEX := posters/anniversary_notice_instagram_bg2.tex
NOTICE_INSTAGRAM_BG2_PDF := posters/anniversary_notice_instagram_bg2.pdf
NOTICE_INSTAGRAM_BG2_PNG := posters/anniversary_notice_instagram_bg2.png
NOTICE_INSTAGRAM_BG3_TEX := posters/anniversary_notice_instagram_bg3.tex
NOTICE_INSTAGRAM_BG3_PDF := posters/anniversary_notice_instagram_bg3.pdf
NOTICE_INSTAGRAM_BG3_PNG := posters/anniversary_notice_instagram_bg3.png
NOTICE_INSTAGRAM_BG4_TEX := posters/anniversary_notice_instagram_bg4.tex
NOTICE_INSTAGRAM_BG4_PDF := posters/anniversary_notice_instagram_bg4.pdf
NOTICE_INSTAGRAM_BG4_PNG := posters/anniversary_notice_instagram_bg4.png
PDFJAM := /Library/TeX/texbin/pdfjam
ENGINE := xelatex
ENGINE_FLAGS := -interaction=nonstopmode -halt-on-error

.PHONY: all poster notice notice-a5 notice-a4 notice-a4-single-side notice-color notice-color-a5 notice-color-a4 notice-instagram notice-instagram-png notice-instagram-bg2 notice-instagram-bg2-png notice-instagram-bg3 notice-instagram-bg3-png notice-instagram-bg4 notice-instagram-bg4-png clean distclean force-notice force-poster

all: poster notice-a4 notice-color-a4

poster: $(POSTER_PDF)

notice: notice-a4

notice-a5: $(NOTICE_A5_PDF)

notice-a4: $(NOTICE_A4_PDF)

notice-a4-single-side: $(NOTICE_A4_SINGLE_SIDE_PDF)

notice-color: notice-color-a4

notice-color-a5: $(NOTICE_COLOR_A5_PDF)

notice-color-a4: $(NOTICE_COLOR_A4_PDF)

notice-instagram: $(NOTICE_INSTAGRAM_PDF)

notice-instagram-png: $(NOTICE_INSTAGRAM_PNG)

notice-instagram-bg2: $(NOTICE_INSTAGRAM_BG2_PDF)

notice-instagram-bg2-png: $(NOTICE_INSTAGRAM_BG2_PNG)

notice-instagram-bg3: $(NOTICE_INSTAGRAM_BG3_PDF)

notice-instagram-bg3-png: $(NOTICE_INSTAGRAM_BG3_PNG)

notice-instagram-bg4: $(NOTICE_INSTAGRAM_BG4_PDF)

notice-instagram-bg4-png: $(NOTICE_INSTAGRAM_BG4_PNG)

$(POSTER_PDF): $(POSTER_TEX)
	@echo "Building poster with $(ENGINE)…"
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<

$(NOTICE_A5_PDF): $(NOTICE_TEX)
	@echo "Building A5 notice with $(ENGINE)…"
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<

$(NOTICE_A4_PDF): $(NOTICE_A5_PDF)
	@echo "Combining two A5 pages into A4 with pdfjam…"
	$(PDFJAM) --nup 1x2 --a4paper $(NOTICE_A5_PDF) '1,1' -o $@

$(NOTICE_A4_SINGLE_SIDE_PDF): $(NOTICE_A4_SINGLE_SIDE_TEX)
	@echo "Building single-side A4 notice with $(ENGINE)…"
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<

$(NOTICE_COLOR_A5_PDF): $(NOTICE_COLOR_TEX)
	@echo "Building A5 color notice with $(ENGINE)…"
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<

$(NOTICE_COLOR_A4_PDF): $(NOTICE_COLOR_A5_PDF)
	@echo "Combining two A5 color pages into A4 with pdfjam…"
	$(PDFJAM) --nup 1x2 --a4paper $(NOTICE_COLOR_A5_PDF) '1,1' -o $@

$(NOTICE_INSTAGRAM_PDF): $(NOTICE_INSTAGRAM_TEX)
	@echo "Building Instagram poster with $(ENGINE)…"
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<

$(NOTICE_INSTAGRAM_PNG): $(NOTICE_INSTAGRAM_PDF)
	@echo "Converting Instagram poster PDF to PNG (1080x1080px)…"
	magick -density 300 $(NOTICE_INSTAGRAM_PDF) -quality 100 -resize 1080x1080 $@

$(NOTICE_INSTAGRAM_BG2_PDF): $(NOTICE_INSTAGRAM_BG2_TEX)
	@echo "Building Instagram poster (bg2) with $(ENGINE)…"
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<

$(NOTICE_INSTAGRAM_BG2_PNG): $(NOTICE_INSTAGRAM_BG2_PDF)
	@echo "Converting Instagram poster (bg2) PDF to PNG (1080x1080px)…"
	magick -density 300 $(NOTICE_INSTAGRAM_BG2_PDF) -quality 100 -resize 1080x1080 $@

$(NOTICE_INSTAGRAM_BG3_PDF): $(NOTICE_INSTAGRAM_BG3_TEX)
	@echo "Building Instagram poster (bg3) with $(ENGINE)…"
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<

$(NOTICE_INSTAGRAM_BG3_PNG): $(NOTICE_INSTAGRAM_BG3_PDF)
	@echo "Converting Instagram poster (bg3) PDF to PNG (1080x1080px)…"
	magick -density 300 $(NOTICE_INSTAGRAM_BG3_PDF) -quality 100 -resize 1080x1080 $@

$(NOTICE_INSTAGRAM_BG4_PDF): $(NOTICE_INSTAGRAM_BG4_TEX)
	@echo "Building Instagram poster (bg4) with $(ENGINE)…"
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<
	$(ENGINE) $(ENGINE_FLAGS) -output-directory=$(dir $@) $<

$(NOTICE_INSTAGRAM_BG4_PNG): $(NOTICE_INSTAGRAM_BG4_PDF)
	@echo "Converting Instagram poster (bg4) PDF to PNG (1080x1080px)…"
	magick -density 300 $(NOTICE_INSTAGRAM_BG4_PDF) -quality 100 -resize 1080x1080 $@

clean:
	@rm -f posters/*.aux posters/*.log posters/*.out posters/*.toc
	@rm -f $(POSTER_PDF) $(NOTICE_A5_PDF) $(NOTICE_A4_PDF) $(NOTICE_A4_SINGLE_SIDE_PDF) $(NOTICE_COLOR_A5_PDF) $(NOTICE_COLOR_A4_PDF) $(NOTICE_INSTAGRAM_PDF) $(NOTICE_INSTAGRAM_PNG) $(NOTICE_INSTAGRAM_BG2_PDF) $(NOTICE_INSTAGRAM_BG2_PNG) $(NOTICE_INSTAGRAM_BG3_PDF) $(NOTICE_INSTAGRAM_BG3_PNG) $(NOTICE_INSTAGRAM_BG4_PDF) $(NOTICE_INSTAGRAM_BG4_PNG)

distclean: clean
	@rm -f $(POSTER_PDF) $(NOTICE_A5_PDF) $(NOTICE_A4_PDF) $(NOTICE_A4_SINGLE_SIDE_PDF) $(NOTICE_COLOR_A5_PDF) $(NOTICE_COLOR_A4_PDF) $(NOTICE_INSTAGRAM_PDF) $(NOTICE_INSTAGRAM_PNG) $(NOTICE_INSTAGRAM_BG2_PDF) $(NOTICE_INSTAGRAM_BG2_PNG) $(NOTICE_INSTAGRAM_BG3_PDF) $(NOTICE_INSTAGRAM_BG3_PNG) $(NOTICE_INSTAGRAM_BG4_PDF) $(NOTICE_INSTAGRAM_BG4_PNG)

force-notice:
	@rm -f $(NOTICE_A5_PDF) $(NOTICE_A4_PDF)
	@$(MAKE) notice-a4

force-poster:
	@rm -f $(POSTER_PDF)
	@$(MAKE) poster

