# Stage 1: Install dependencies & run unit tests
FROM node:24-alpine AS builder
WORKDIR /usr/app

COPY app/index.js app/index.test.js ./
RUN npm install express && node --test

# Stage 2: Minimal runtime image
FROM node:24-alpine
WORKDIR /usr/app
    
COPY --from=builder /usr/app/index.js ./index.js
COPY --from=builder /usr/app/node_modules ./node_modules

EXPOSE 4444
HEALTHCHECK --interval=10s --timeout=2s --start-period=5s \
  CMD node -e "fetch('http://localhost:4444/').then(r => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"

CMD ["node", "index.js"]