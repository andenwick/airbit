FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY screenshot.png /usr/share/nginx/html/screenshot.png
EXPOSE 80
