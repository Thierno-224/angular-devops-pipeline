FROM node:22.18.0 AS build

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci

COPY . .

RUN npm run build


FROM nginx:1.27 AS runtime

COPY nginx/nginx.conf /etc/nginx/nginx.conf

COPY --from=build /app/dist/olympic-games-starter/browser/ /app/

EXPOSE 80
