# Multi-Stage Dockerfile for sample-react-app
# Stage 1: Build static assets using Node.js alpine
FROM node:18-alpine AS builder

WORKDIR /app

# Copy dependency specifications
COPY package.json package-lock.json ./

# Install dependencies deterministically
RUN npm ci

# Copy source code and build production bundle
COPY . .
RUN npm run build

# Stage 2: Serve static assets using Nginx alpine
FROM nginx:alpine AS runner

# Copy customized Nginx configuration if needed or default static distribution
COPY --from=builder /app/build /usr/share/nginx/html

# Expose HTTP port
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
