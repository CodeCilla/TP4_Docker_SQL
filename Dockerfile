FROM node:latest

COPY server.js /app/
COPY package.json  /app/


WORKDIR /app

RUN npm install

CMD ["npm", "start"]