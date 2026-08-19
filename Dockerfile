# Imagem base Node.js
FROM node:20-alpine

# Diretório de trabalho
WORKDIR /app

# Copiar dependências
COPY package*.json ./
RUN npm ci --only=production

# Copiar código
COPY . .

# Porta da aplicação
EXPOSE 3000

# Healthcheck
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:3000/health || exit 1

# Iniciar aplicação
CMD ["node", "server.js"]
