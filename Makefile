
include creds.mk

FTP_HOST ?= ftp://ftp.example.com
FTP_USER ?= user
FTP_PASS ?= password

.PHONY: build deploy

build:
	npm run build

# deploy to ftp
deploy: build
	lftp -u $(FTP_USER),$(FTP_PASS) $(FTP_HOST) -e "mirror -R dist www; bye"