# USE a samll image base 
FROM node:18-alpine AS base 
WORKDIR /app


# Install deps separately for caching
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

# Copy the source code
COPY . .


# Fix permissions BEFORE switching user
# RUN chown -R node:node /app

# Run as nontroot (alpine node image includes a node user)
USER node
# Expose the port the app runs on
EXPOSE 3000
ENV NODE_ENV=production
# Start the application
CMD ["npm", "start"]