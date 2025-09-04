# Base Image
FROM node:alpine

# Working Directory
WORKDIR /app

# Install Dependencies
COPY package*.json ./
RUN npm install

# Copy Application Code
COPY ./ ./

# Default Command
CMD ["npm", "start"]