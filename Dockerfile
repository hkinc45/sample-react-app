# Stage 1: Build stage
FROM node:18-alpine AS builder

WORKDIR /app

# Copy package management files
COPY package.json yarn.lock ./

# Install dependencies with frozen lockfile for deterministic builds
RUN yarn install --frozen-lockfile

# Copy source code and configuration
COPY . .

# Run production build
RUN yarn build

# Stage 2: Serving stage
FROM nginx:alpine

# Copy custom Nginx configuration if needed or use default static html dir
COPY --from=builder /app/build /usr/share/nginx/html

# Expose HTTP port 80
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
