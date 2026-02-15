FROM essensyshub/essensys-base:raspberry.2026.02

RUN apk add --no-cache nginx

# Config par defaut
COPY nginx.conf /etc/nginx/nginx.conf
COPY conf.d/default.conf /etc/nginx/http.d/default.conf

RUN mkdir -p /run/nginx /var/www/html

EXPOSE 80

VOLUME ["/etc/nginx/http.d", "/var/www/html"]

CMD ["nginx", "-g", "daemon off;"]
