set default-list
# Local deployments can set FTP credentials in .env (see .env.example).
set dotenv-load

# Install dependencies, build the site, and deploy it.
all: deps build deploy

# Install dependencies from the lockfile.
deps:
    npm ci

# Build the static site in dist/.
build:
    npm run build

# Upload dist to www over FTPS.
deploy:
    LFTP_PASSWORD="${FTP_PASS-password}" lftp --env-password --user "${FTP_USER-user}" "${FTP_HOST-ftp://ftp.example.com}" -e "\
        set ftp:ssl-force true; \
        set ftp:ssl-protect-data true; \
        set ftp:ssl-auth TLS; \
        set ftp:passive-mode true; \
        set ssl:verify-certificate yes; \
        mirror -R dist www; \
        bye"
