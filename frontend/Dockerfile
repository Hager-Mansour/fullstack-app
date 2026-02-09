# build stage
FROM node:18-alpine AS build
WORKDIR /app

ENV REACT_APP_API_URL=/api

COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# runtime stage
FROM nginx:alpine

# remove default config
RUN rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf

# copy react build
COPY --from=build /app/build /usr/share/nginx/html

# 🔴 شغالة كـ root (default)
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
