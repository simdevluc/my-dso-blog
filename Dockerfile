FROM node:26-alpine as builder

WORKDIR /app

ARG BLOG_ENABLED=false
ARG DEPLOYMENT_URL="https://simdevluc.github.io"
ARG DEPLOYMENT_BRANCH="setup-blog"
ARG GITHUB_ORG="simdevluc"
ARG GITHUB_PROJECT="my-dso-blog"

COPY . $WORKDIR

RUN npm ci && npm run build

FROM nginx:latest as runner

COPY --from=builder /app/build /usr/share/nginx/html
