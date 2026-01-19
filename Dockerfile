# ---------- Stage 1: Dependencies ----------
FROM node:20-alpine AS deps
WORKDIR /deps
COPY package.json .
RUN npm install --production

# ---------- Stage 2: Builder ----------
FROM node:20-alpine AS builder
WORKDIR /build
COPY --from=deps /deps/node_modules ./node_modules
COPY index.js .

# ---------- Stage 3: Runtime ----------
FROM node:20-alpine
WORKDIR /app
COPY --from=builder /build/index.js .
COPY --from=deps /deps/node_modules ./node_modules
EXPOSE 3000
CMD ["node", "index.js"]
