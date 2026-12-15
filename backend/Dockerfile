FROM node:20-alpine

WORKDIR /app

RUN npm init -y && npm install express mysql2 dotenv

# Copy application files
COPY server.js .
COPY .env.example ./.env

EXPOSE 3000

CMD ["node", "server.js"]