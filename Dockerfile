FROM node:20-alpine

RUN apk add --no-cache ffmpeg jemalloc

WORKDIR /app

COPY package*.json ./
RUN npm install --omit=dev

COPY . .

EXPOSE 3000

ENV LD_PRELOAD=/usr/lib/libjemalloc.so.2
ENV MALLOC_CONF="background_thread:true,dirty_decay_ms:1000,muzzy_decay_ms:1000"
ENV NODE_OPTIONS="--max-old-space-size=360 --expose-gc"

CMD ["npm", "start"]
