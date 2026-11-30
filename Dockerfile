FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html
COPY backsilo-logo.svg /usr/share/nginx/html/backsilo-logo.svg
COPY backsilo-logos-pistes.svg /usr/share/nginx/html/backsilo-logos-pistes.svg

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
