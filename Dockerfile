FROM nginx:1.31.2-alpine

COPY ./nginx/nginx.conf /etc/nginx/nginx.conf
COPY ./certs /etc/nginx/certs
COPY ./site /usr/share/nginx/html

EXPOSE 80 443
