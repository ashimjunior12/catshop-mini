FROM node:22-slim
RUN mkdir -p /app && chown -R node:node /app
WORKDIR /app

ARG APP_VERSION

ENV APP_VERSION=$APP_VERSION

COPY --chown=node:node package*.json ./

RUN npm ci

COPY --chown=node:node . . 
USER node
CMD ["npm", "start"]
