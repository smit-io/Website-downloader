FROM node:20-alpine

# GNU wget (busybox wget lacks --mirror, which wget/index.js needs)
RUN apk add --no-cache wget

WORKDIR /app

COPY package*.json ./
RUN npm ci --omit=dev

COPY . .

EXPOSE 3000
CMD ["node", "./bin/www"]
