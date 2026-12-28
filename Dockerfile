FROM ubuntu:latest

RUN apt-get update && apt-get install -y nginx

RUN rm -f /etc/nginx/sites-enabled/default

COPY index.html /var/www/html/index.html
COPY mysite.conf /etc/nginx/conf.d/mysite.conf

EXPOSE 80

ENTRYPOINT ["nginx", "-g", "daemon off;"]