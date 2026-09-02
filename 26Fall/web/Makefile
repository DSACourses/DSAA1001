# DSAA1001 Fall 2026 Module 1 website

ROOT := ..
MKDOCS := mkdocs
PIP := pip3
DOCS_DIR := docs
SITE_DIR := site
PDF_DIR := $(DOCS_DIR)/pdfs

WEEK0_PDF := $(ROOT)/lectures/week0/week0-logistics-slides.pdf
WEEK1_PDF := $(ROOT)/lectures/week1/1.advanced-learning-sheet-revised.pdf

DEPLOY_REMOTE := dsaa-pages
DEPLOY_URL := https://DSACourses@github.com/DSACourses/dsaa1001.git

.PHONY: help check-materials web-build web-serve web-clean web deploy deploy-github install-deps

help:
	@echo "DSAA1001 Fall 2026 website commands"
	@echo "  make web-build     Stage Module 1 PDFs and build the site"
	@echo "  make web-serve     Serve locally at http://127.0.0.1:8000"
	@echo "  make web-clean     Remove generated site output"
	@echo "  make deploy        Deploy the site to GitHub Pages"

check-materials:
	@test -s $(WEEK0_PDF)
	@test -s $(WEEK1_PDF)

web-build: check-materials
	@mkdir -p $(PDF_DIR)
	@rm -f $(PDF_DIR)/1.advanced-learning-sheet.pdf \
		$(PDF_DIR)/2.advanced-learning-sheet.pdf \
		$(PDF_DIR)/3.advanced-learning-sheet.pdf \
		$(PDF_DIR)/merged-learning-sheets.pdf
	@cp -f $(WEEK0_PDF) $(PDF_DIR)/week0-logistics-slides.pdf
	@cp -f $(WEEK1_PDF) $(PDF_DIR)/1.advanced-learning-sheet-revised.pdf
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

.DEFAULT_GOAL := help
