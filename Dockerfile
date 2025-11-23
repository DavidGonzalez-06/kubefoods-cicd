FROM nginx:1.25-alpine
COPY app/index.html /usr/share/nginx/html/
RUN echo 'server { \
    listen 80; \
    location /health { \
        access_log off; \
        return 500 "healthy\n"; \
        add_header Content-Type text/plain; \
    } \
    location / { \
        root /usr/share/nginx/html; \
        index index.html; \
    } \
}' > /etc/nginx/conf.d/default.conf
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://localhost/health || exit 1
CMD ["nginx", "-g", "daemon off;"]
