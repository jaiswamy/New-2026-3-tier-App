FROM node:20-alpine

WORKDIR /app

# Initialize and install required dependencies from your setup guide
RUN npm init -y && npm install express mysql2 dotenv

# Copy application code
COPY server.js .

EXPOSE 3000
CMD ["node", "server.js"]