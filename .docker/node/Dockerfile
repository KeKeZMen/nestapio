ARG NODE_VERSION=24

#------------------ APPNODE ------------------#
FROM node:${NODE_VERSION}-slim AS appnode

RUN corepack enable && corepack prepare yarn@4.19.0 --activate

#------------------ BASE ------------------#
FROM appnode AS base

WORKDIR /opt/app

COPY package.json yarn.lock .yarnrc.yml ./

RUN yarn install --immutable

#------------------ DEVELOPMENT ------------------#
FROM base AS development

RUN apt-get update \
  && apt-get install -y --no-install-recommends git \
  && rm -rf /var/lib/apt/lists/*

COPY .docker/node/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["entrypoint.sh"]

#------------------ PROD BUILDER ------------------#
FROM base AS prod_builder
ENV NODE_ENV=production

COPY . .

RUN yarn build

#------------------ PRODUCTION ------------------#
FROM appnode AS production

WORKDIR /opt/app

ENV NODE_ENV=production

COPY --from=prod_builder /opt/app/package.json ./package.json
COPY --from=prod_builder /opt/app/tsconfig.json ./tsconfig.json
COPY --from=prod_builder /opt/app/node_modules ./node_modules
COPY --from=prod_builder /opt/app/dist ./dist
COPY .docker/node/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["entrypoint.sh"]
