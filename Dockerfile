FROM node:26.13.1 AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

FROM nginx:1.31.10-alpine AS runtime
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 8080
