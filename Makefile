BUILD_DIR := build
LATEXMK := latexmk -pdf -interaction=nonstopmode -outdir=$(BUILD_DIR)

.PHONY: all main coverpage clean distclean

all: main coverpage

main:
	mkdir -p $(BUILD_DIR)
	$(LATEXMK) main.tex

coverpage:
	mkdir -p $(BUILD_DIR)
	$(LATEXMK) coverpage.tex

clean:
	$(LATEXMK) -c main.tex coverpage.tex
	rm -rf $(BUILD_DIR)/chapters $(BUILD_DIR)/*.bbl $(BUILD_DIR)/*.run.xml

distclean:
	rm -rf $(BUILD_DIR)/*
