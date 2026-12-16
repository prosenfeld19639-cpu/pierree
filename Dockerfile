FROM mcr.microsoft.com/playwright:v1.66.0-noble
WORKDIR /app
COPY package.json .
RUN npm install --omit=dev
COPY server.js .
USER pwuser
CMD ["node", "server.js"]
