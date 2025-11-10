-- Schema para las tablas clientes y compras
CREATE TABLE clientes (
  id_cliente SERIAL PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  correo VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE compras (
  id_compra SERIAL PRIMARY KEY,
  id_cliente INT NOT NULL REFERENCES clientes(id_cliente),
  fecha_compra DATE NOT NULL
);
