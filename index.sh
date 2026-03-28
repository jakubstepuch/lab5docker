#!/bin/sh

IP=$(hostname -i | awk '{print $1}')
HOST=$(hostname)

cat > /out/index.html <<EOF2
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
EOF2
