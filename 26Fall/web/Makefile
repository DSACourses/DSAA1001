# DSAA1001 Fall 2026 Module 1 website

ROOT := ..
MKDOCS := mkdocs
PIP := pip3
DOCS_DIR := docs
SITE_DIR := site
PDF_DIR := $(DOCS_DIR)/pdfs

WEEK0_PDF := $(ROOT)/lectures/week0/week0-logistics-slides.pdf
WEEK1_PDF := $(ROOT)/lectures/week1/1.web-learning-sheet.pdf
WEEK2_PDF := $(ROOT)/lectures/week2/2.web-learning-sheet.pdf
WEEK3_PDF := $(ROOT)/lectures/week3/3.web-learning-sheet.pdf
LEC2_VALIDATION_PDF := $(ROOT)/lectures/lec2/2.validation.pdf
LEC4_VALIDATION_PDF := $(ROOT)/lectures/lec4/4.validation.pdf
LEC6_VALIDATION_PDF := $(ROOT)/lectures/lec6/6.validation.pdf
LEC8_VALIDATION_PDF := $(ROOT)/lectures/lec8/8.validation.pdf
WEEK1_CHEAT_SHEET_PDF := $(ROOT)/lectures/week1/week1-cheat-sheet.pdf
WEEK2_CHEAT_SHEET_PDF := $(ROOT)/lectures/week2/week2-cheat-sheet.pdf
WEEK3_CHEAT_SHEET_PDF := $(ROOT)/lectures/week3/week3-cheat-sheet.pdf

DEPLOY_REMOTE := dsaa-pages
DEPLOY_URL := https://DSACourses@github.com/DSACourses/dsaa1001.git

.PHONY: default help check-materials web-build web-serve web-clean web deploy deploy-github install-deps

default:
	@$(MAKE) web-build && $(MAKE) deploy

help:
	@echo "DSAA1001 Fall 2026 website commands"
	@echo "  make web-build     Stage Module 1 PDFs and build the site"
	@echo "  make web-serve     Serve locally at http://127.0.0.1:8000"
	@echo "  make web-clean     Remove generated site output"
	@echo "  make deploy        Deploy the site to GitHub Pages"

check-materials:
	@test -s $(WEEK0_PDF)
	@test -s $(WEEK1_PDF)
	@test -s $(WEEK2_PDF)
	@test -s $(WEEK3_PDF)
	@test -s $(LEC2_VALIDATION_PDF)
	@test -s $(LEC4_VALIDATION_PDF)
	@test -s $(LEC6_VALIDATION_PDF)
	@test -s $(LEC8_VALIDATION_PDF)
	@test -s $(WEEK1_CHEAT_SHEET_PDF)
	@test -s $(WEEK2_CHEAT_SHEET_PDF)
	@test -s $(WEEK3_CHEAT_SHEET_PDF)

web-build: check-materials
	@mkdir -p $(PDF_DIR)
	@rm -f $(PDF_DIR)/1.1.web-learning-sheet.pdf \
		$(PDF_DIR)/2.1.web-learning-sheet.pdf \
		$(PDF_DIR)/3.1.web-learning-sheet.pdf \
		$(PDF_DIR)/1.web-learning-sheet.pdf \
		$(PDF_DIR)/2.web-learning-sheet.pdf \
		$(PDF_DIR)/3.web-learning-sheet.pdf \
		$(PDF_DIR)/1.advanced-learning-sheet.pdf \
		$(PDF_DIR)/2.advanced-learning-sheet.pdf \
		$(PDF_DIR)/3.advanced-learning-sheet.pdf \
		$(PDF_DIR)/merged-learning-sheets.pdf
	@cp -f $(WEEK0_PDF) $(PDF_DIR)/week0-logistics-slides.pdf
	@cp -f $(LEC2_VALIDATION_PDF) $(PDF_DIR)/2.validation.pdf
	@cp -f $(LEC4_VALIDATION_PDF) $(PDF_DIR)/4.validation.pdf
	@cp -f $(LEC6_VALIDATION_PDF) $(PDF_DIR)/6.validation.pdf
	@cp -f $(LEC8_VALIDATION_PDF) $(PDF_DIR)/8.validation.pdf
	@cp -f $(WEEK1_CHEAT_SHEET_PDF) $(PDF_DIR)/week1-cheat-sheet.pdf
	@cp -f $(WEEK2_CHEAT_SHEET_PDF) $(PDF_DIR)/week2-cheat-sheet.pdf
	@cp -f $(WEEK3_CHEAT_SHEET_PDF) $(PDF_DIR)/week3-cheat-sheet.pdf
	@for week in 1 2 3; do \
		source="$(ROOT)/lectures/week$$week/$$week.web-learning-sheet.pdf"; \
		destination="$(PDF_DIR)/$$week.web-learning-sheet.pdf"; \
		cp -f "$$source" "$$destination"; \
	done
	@$(MKDOCS) build --strict --clean


web-serve:
	@$(MKDOCS) serve

web-clean:
	@rm -rf $(SITE_DIR)

web: web-build

deploy-github: web-build
	@if git remote get-url $(DEPLOY_REMOTE) >/dev/null 2>&1; then \
		git remote set-url $(DEPLOY_REMOTE) $(DEPLOY_URL); \
	else \
		git remote add $(DEPLOY_REMOTE) $(DEPLOY_URL); \
	fi
	@$(MKDOCS) gh-deploy --force --remote-name $(DEPLOY_REMOTE)

deploy: deploy-github

install-deps:
	@$(PIP) install mkdocs mkdocs-material pymdown-extensions

.DEFAULT_GOAL := default
