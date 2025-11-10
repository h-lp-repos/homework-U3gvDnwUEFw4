# Guía de Solución de Referencia

## Consulta con subconsulta
```sql
SELECT nombre, correo
FROM clientes
WHERE id_cliente IN (
  SELECT id_cliente
  FROM compras
  WHERE fecha_compra >= '2023-05-01'
);
```

## Consulta optimizada con JOIN (Plus)
```sql
SELECT c.nombre, c.correo
FROM clientes c
JOIN compras cmp ON c.id_cliente = cmp.id_cliente
WHERE cmp.fecha_compra >= '2023-05-01'
GROUP BY c.id_cliente, c.nombre, c.correo
ORDER BY c.nombre;
```

## Resultados esperados
| nombre        | correo                 |
|---------------|------------------------|
| Ana Martínez  | ana.martinez@email.com |
| Carlos Gómez  | carlos.gomez@email.com |
| Luis Pérez    | luis.perez@email.com   |

La consulta con JOIN aporta mejor performance al evitar subconsultas. Los resultados están ordenados alfabéticamente por nombre de cliente.
