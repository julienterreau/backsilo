FROM node:alpine

WORKDIR /app

COPY server.js .
COPY index.html backsilo-logo.svg backsilo-logos-pistes.svg ./public/

EXPOSE 80

CMD ["node", "server.js"]
