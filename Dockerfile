FROM node:alpine AS buildstage
WORKDIR /app

ADD https://github.com/devopsinsiders/elearn-frontend.git .

RUN npm install
RUN npm run build

FROM nginx:stable-alpine
COPY --from=buildstage /app/build/ /usr/share/nginx/html/
