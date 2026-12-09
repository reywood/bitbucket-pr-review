ROOT_DIR := $(shell pwd)
BUILD_DIR := $(ROOT_DIR)/build
VERSION := $(shell grep '"version":' $(ROOT_DIR)/manifest.json | sed -E 's/.*"version": "([^"]+)".*/\1/')
DATE := $(shell date '+%Y%m%d-%H%M%S')
BUNDLE_FILE_NAME := bitbucket-pr-$(VERSION).zip
BUNDLE_FILE_PATH := $(BUILD_DIR)/$(BUNDLE_FILE_NAME)
BIN_DIR := node_modules/.bin
ESLINT := $(BIN_DIR)/eslint
SASS := $(BIN_DIR)/sass
SASS_LINT := $(BIN_DIR)/sass-lint

.PHONY: bundle clean compile-scss lint test

bundle: lint $(BUNDLE_FILE_PATH)

clean:
	rm -rf $(BUILD_DIR)

compile-scss: $(SASS)
	$(SASS) --no-source-map src/style.scss src/style.css
	$(SASS) --no-source-map --watch src/style.scss src/style.css

lint: $(ESLINT) $(SASS_LINT)
	$(ESLINT) src/
	$(SASS_LINT) -v -q src/*.scss

test: lint
	open $(ROOT_DIR)/tests/index.html

$(BUNDLE_FILE_PATH):
	mkdir -p $(BUILD_DIR)
	zip -r $(BUNDLE_FILE_PATH) manifest.json src/*.js src/*.css images/*.png _locales/**/*.json
	@echo Created bundle $(BUNDLE_FILE_PATH)

$(ESLINT):
	npm install

$(SASS):
	npm install

$(SASS_LINT):
	npm install
