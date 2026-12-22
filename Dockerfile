
FROM node:22-alpine

WORKDIR /app

RUN npm install -g json-server@0.17.4 && npm cache clean --force

COPY db.json .

EXPOSE 3000

HEALTHCHECK --interval=5s --timeout=3s --retries=10 \
  CMD wget -qO- http://localhost:3000/posts > /dev/null || exit 1

CMD ["json-server", "--host", "0.0.0.0", "--port", "3000", "db.json"]
