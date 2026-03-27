# Use Node.js Alpine image for smaller size
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci --only=production

# Copy presentation files
COPY . .

# Expose port 8080
EXPOSE 8080

# Start the server
CMD ["npm", "start"]
