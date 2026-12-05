FROM nginx:alpine

COPY index.html.template style.css /usr/share/nginx/html/
COPY render-index.sh /docker-entrypoint.d/40-render-index.sh
RUN chmod +x /docker-entrypoint.d/40-render-index.sh \
    && rm -f /usr/share/nginx/html/index.html

EXPOSE 80
