-- Datos de ejemplo para tablas clientes y compras
INSERT INTO clientes (nombre, correo) VALUES
('Ana Martínez', 'ana.martinez@email.com'),
('Luis Pérez', 'luis.perez@email.com'),
('Carlos Gómez', 'carlos.gomez@email.com');

INSERT INTO compras (id_cliente, fecha_compra) VALUES
(1, '2023-05-15'),
(2, '2023-04-20'),
(2, '2023-05-02'),
(3, '2023-05-10');
