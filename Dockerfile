# Imatge oficial de Postgres
FROM postgres:17

# Variables d'entorn per a la BD
ENV POSTGRES_USER=isard
ENV POSTGRES_PASSWORD=pirineus
ENV POSTGRES_DB=chinook

# Copiem l'script SQL a la carpeta d'inicialització
COPY Chinook_PostgreSql-utf8.sql /docker-entrypoint-initdb.d/
