#############
# Variables #
#############
CURRENT_DATE := $(shell date +%Y%m%d)

BUILD_DIR := build
DIST_DIR  := dist

ROSARY_DOC        := rosario_angelus
ROSARY_MOBILE_DOC := rosario_angelus_movil
WAKEUP_DOC        := acostarse_levantarse
WEEK_DOC          := semana_santificada
WEEK_SP_DOC       := semana_santificada_castellano

OUTPUT_ROSARY        := $(CURRENT_DATE)_$(ROSARY_DOC)
OUTPUT_ROSARY_MOBILE := $(CURRENT_DATE)_$(ROSARY_MOBILE_DOC)
OUTPUT_WAKEUP        := $(CURRENT_DATE)_$(WAKEUP_DOC)
OUTPUT_WEEK          := $(CURRENT_DATE)_$(WEEK_DOC)
OUTPUT_WEEK_SP       := $(CURRENT_DATE)_$(WEEK_SP_DOC)

LATEXMK := TEXINPUTS=.:./styles//: latexmk -lualatex -interaction=nonstopmode -halt-on-error -outdir=$(BUILD_DIR)

.PHONY: all rosary rosary_mobile wakeup week week_sp clean dirs

################
# Build targets
################
all: rosary rosary_mobile wakeup week week_sp

dirs:
	mkdir -p $(BUILD_DIR) $(DIST_DIR)

rosary: dirs
	rm -f $(DIST_DIR)/*_$(ROSARY_DOC).pdf
	$(LATEXMK) -jobname=$(OUTPUT_ROSARY) 00_rosario_bilingue.tex
	cp $(BUILD_DIR)/$(OUTPUT_ROSARY).pdf $(DIST_DIR)/$(OUTPUT_ROSARY).pdf

rosary_mobile: dirs
	rm -f $(DIST_DIR)/*_$(ROSARY_MOBILE_DOC).pdf
	$(LATEXMK) -jobname=$(OUTPUT_ROSARY_MOBILE) 00_rosario_bilingue_movil.tex
	cp $(BUILD_DIR)/$(OUTPUT_ROSARY_MOBILE).pdf $(DIST_DIR)/$(OUTPUT_ROSARY_MOBILE).pdf

wakeup: dirs
	rm -f $(DIST_DIR)/*_$(WAKEUP_DOC).pdf
	$(LATEXMK) -jobname=$(OUTPUT_WAKEUP) 01_levantarse_acostarse.tex
	cp $(BUILD_DIR)/$(OUTPUT_WAKEUP).pdf $(DIST_DIR)/$(OUTPUT_WAKEUP).pdf

week: dirs
	rm -f $(DIST_DIR)/*_$(WEEK_DOC).pdf
	$(LATEXMK) -jobname=$(OUTPUT_WEEK) 03_semana.tex
	cp $(BUILD_DIR)/$(OUTPUT_WEEK).pdf $(DIST_DIR)/$(OUTPUT_WEEK).pdf

week_sp: dirs
	rm -f $(DIST_DIR)/*_$(WEEK_SP_DOC).pdf
	$(LATEXMK) -jobname=$(OUTPUT_WEEK_SP) 03_semana_castellano.tex
	cp $(BUILD_DIR)/$(OUTPUT_WEEK_SP).pdf $(DIST_DIR)/$(OUTPUT_WEEK_SP).pdf

clean:
	rm -rf $(BUILD_DIR) $(DIST_DIR)
	rm -f *.aux *.fls *.log *.fdb_latexmk *.bbl *.bcf *.blg *.out *.run.xml *.gaux *.glog *.synctex.gz
