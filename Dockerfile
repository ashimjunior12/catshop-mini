FROM node:22-slim
WORKDIR /app

ARG APP_VERSION

ENV APP_VERSION=$APP_VERSION

COPY package*.json ./

RUN npm ci

COPY . . 
CMD ["npm", "start"]
