FROM alpine:3.20 AS stage1

ARG VERSION=1.0.0
RUN mkdir -p /app
RUN printf '%s\n' "$VERSION" > /app/version.txt

FROM nginx:alpine

RUN apk add --no-cache curl bash

COPY --from=stage1 /app/version.txt /usr/share/nginx/html/version.txt

RUN cat > /docker-entrypoint.d/10-generate-index.sh <<'EOF2'
#!/bin/sh
IP=$(hostname -i | awk '{print $1}')
HOST=$(hostname)
VERSION=$(cat /usr/share/nginx/html/version.txt)

cat > /usr/share/nginx/html/index.html <<EOF3
<!DOCTYPE html>
<html lang="pl">
<head>
  <meta charset="UTF-8">
  <title>Lab 5</title>
</head>
<body>
  <h1>Laboratorium 5</h1>
  <p>Adres IP serwera: ${IP}</p>
  <p>Nazwa serwera (hostname): ${HOST}</p>
  <p>Wersja aplikacji: ${VERSION}</p>
</body>
</html>
EOF3
EOF2

RUN chmod +x /docker-entrypoint.d/10-generate-index.sh

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --retries=3 CMD curl -f http://localhost/ || exit 1
