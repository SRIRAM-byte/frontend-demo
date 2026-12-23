# Stage 1: Build React app
# FROM node:22.11.0 AS build
# WORKDIR /app
# COPY . .
# RUN npm install \
#   && npm run build \
#   && cp -r build server \
#   && cd server \
#   && npm install 


# # Stage 2: Rnunning the BFF Server
# FROM node:22-alpine AS final
# WORKDIR /server
# COPY --from=build /app/server .
# EXPOSE 5000
# CMD ["node", "index.js"]

#for my cicd

FROM node:20-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build
 
FROM nginxinc/nginx-unprivileged:1.27-alpine AS runtime
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/build /usr/share/nginx/html
USER 101
EXPOSE 8080

