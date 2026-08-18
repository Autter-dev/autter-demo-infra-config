FROM node:24-alpine
WORKDIR /app
COPY services/api/package.json ./package.json
RUN npm install --omit=dev
COPY services/api .
ENV NODE_ENV=production
CMD ["npm","start"]
