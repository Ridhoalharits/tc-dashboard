#!/bin/sh
# Runs at container start (nginx image runs /docker-entrypoint.d/*.sh).
# Fills ${NAME} in the template from the environment, HTML-escaped.
set -e

NAME="${NAME:-Guest}"
NAME=$(printf '%s' "$NAME" | sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g' -e 's/"/\&quot;/g')
export NAME

envsubst '${NAME}' < /usr/share/nginx/html/index.html.template > /usr/share/nginx/html/index.html
