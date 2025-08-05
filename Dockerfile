# Base image
FROM node:18-alpine

# Set working directory
WORKDIR /Wanderlust

# Copy package files
COPY package*.json ./

# Install dependencies inside container
RUN npm install

# Now copy rest of the app
COPY . .

# Expose the port
EXPOSE 8080

# Start the app
CMD ["npm", "start"]
