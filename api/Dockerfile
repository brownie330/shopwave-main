# Module 8 — kept here from day one so the project is container-ready.
FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY server.js .
USER node
EXPOSE 8080
CMD ["node", "server.js"]
