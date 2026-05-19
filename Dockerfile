# Stage 1: Install dependencies
FROM node:18-alpine AS builder

WORKDIR /app

# Copy package files first — Docker caches this layer
# so npm ci only re-runs if package.json actually changed
COPY package*.json ./
RUN npm ci --only=production

# Copy the rest of the source code
COPY . .

# Stage 2: Lean production image
FROM node:18-alpine

WORKDIR /app

# Only copy what we need from the builder
COPY --from=builder /app .

# Port your app runs on (confirmed: 5000)
EXPOSE 5000

# Start the server — adjust if your package.json uses a different start script
CMD ["node", "src/index.js"]
