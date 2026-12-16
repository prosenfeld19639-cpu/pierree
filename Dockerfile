FROM mcr.microsoft.com/playwright:v1.66.0-noble

# Xvfb (bureau virtuel) + ffmpeg (capture vidéo de l'écran)
USER root
RUN apt-get update && apt-get install -y --no-install-recommends \
    xvfb ffmpeg && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY package.json .
RUN npm install --omit=dev
COPY server.js .
USER pwuser
CMD ["node", "server.js"]
