FROM node:24-alpine

WORKDIR /app

# Eerst alleen package.json + lockfile kopiëren: deze laag (en de npm-install)
# wordt gecachet zolang je dependencies niet veranderen
COPY package*.json ./
RUN npm ci --omit=dev

# Daarna pas de applicatiecode (inclusief views/ en public/)
COPY src ./src

ENV NODE_ENV=production
EXPOSE 3000

# Niet als root draaien; de gebruiker 'node' zit standaard in dit image
USER node

# Zelfde als 'npm start', maar zo krijgt Node het SIGTERM-signaal direct binnen
CMD ["node", "src/index.js"]