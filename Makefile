-include creds.mk
.DEFAULT_GOAL := all

FTP_HOST ?= ftp://ftp.example.com
FTP_USER ?= user
FTP_PASS ?= password

.PHONY: build deploy

deps:
	npm ci

build:
	npm run build

# deploy to ftp
deploy:
	lftp -u "$(FTP_USER),$(FTP_PASS)" "$(FTP_HOST)" -e " \
	set ftp:ssl-force true; \
	set ftp:ssl-protect-data true; \
	set ftp:ssl-auth TLS; \
	set ftp:passive-mode true; \
	set ssl:verify-certificate yes; \
	mirror -R dist www; \
	bye"

all: deps build deploy

.DEFAULT_GOAL := all
