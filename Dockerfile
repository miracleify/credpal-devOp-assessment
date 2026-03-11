# ---------- Stage 1: Build ----------
  FROM node:20-slim AS builder

  WORKDIR /app
  
  # Copy dependency files first (better layer caching)
  COPY app/package*.json ./
  
  # Install dependencies
  RUN npm install
  
  # Copy the rest of the application
  COPY app .
  
  # ---------- Stage 2: Production ----------
  FROM node:20-slim
  
  WORKDIR /app
  
  # Copy built app from builder stage
  COPY --from=builder /app /app
  
  # Use non-root user provided by Node image
  USER node
  
  # Expose application port
  EXPOSE 3000
  
  # Start application
  CMD ["node", "server.js"]