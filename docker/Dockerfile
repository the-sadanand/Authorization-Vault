# ---------- Base ----------
FROM node:20-alpine

# Create app dir
WORKDIR /app

# Install bash (needed for entrypoint)
RUN apk add --no-cache bash

# ---------- Dependencies layer (cached) ----------
COPY package.json package-lock.json* ./
RUN npm ci --omit=optional && npm cache clean --force

# ---------- Copy source ----------
COPY . .

# Make entrypoint executable
RUN apk add --no-cache bash netcat-openbsd

# Expose Hardhat port
EXPOSE 8545

ENTRYPOINT ["bash", "docker/entrypoint.sh"]