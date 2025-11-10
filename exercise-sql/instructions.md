# Instrucciones de conexión y acceso

## Entorno local (PostgreSQL)

1. Instalar PostgreSQL.
2. Crear base de datos de ejemplo:
   ```bash
   createdb ejemplo_db
   ```
3. Ejecutar scripts:
   ```bash
   psql -d ejemplo_db -f database/schema.sql
   psql -d ejemplo_db -f database/data.sql
   ```
4. Conectarse a la base de datos:
   ```bash
   psql -d ejemplo_db
   ```

## Entorno online opcional

Puedes usar [DB Fiddle](https://www.db-fiddle.com/) o [SQL Fiddle](http://sqlfiddle.com/) y copiar los scripts de `database/schema.sql` y `database/data.sql`.
