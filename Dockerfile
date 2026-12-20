# Static site: nginx serves the files as they are, no build step.
# Pinned to a minor version (1.31) so a rebuild does not jump to a new major release.
FROM nginx:1.31-alpine

# Web root of the official nginx image (see /etc/nginx/conf.d/default.conf).
# .dockerignore keeps .git, .idea and the Docker files out of the image.
COPY . /usr/share/nginx/html/

# Documentation only: the container listens on port 80. Publishing is done with -p.
EXPOSE 80
