# Ejercicio: Consulta Básica en SQL para Resolución de un Requerimiento Real

## Contexto y rol

Eres analista de datos en una empresa que necesita obtener datos específicos de la base de datos para evaluar el desempeño de un área clave.

## Objetivos pedagógicos

- Formular consultas SQL para extraer información relevante de una base de datos.
- Utilizar cláusulas SQL fundamentales (SELECT, FROM, WHERE, subconsultas) para resolver problemas prácticos.
- Analizar e interpretar los resultados obtenidos.
- Presentar la solución de manera clara.

## Pasos detallados

1. **Acceso al entorno**: Ejecuta los scripts para crear y poblar la base de datos de ejemplo.
2. **Comprensión del requerimiento**: Necesitamos obtener nombres y correos de clientes con al menos una compra en el último mes.
3. **Formulación de la consulta**: Escribe y ejecuta la consulta SQL.
4. **Ejecución y validación**: Verifica resultados.
5. **Presentación de resultados**: Guarda la consulta y los resultados.
6. **Análisis breve**: Explica en 2–3 oraciones cómo tu consulta responde al requerimiento.

## Ejemplos de entrada/salida

```sql
SELECT nombre, correo
FROM clientes
WHERE id_cliente IN (
  SELECT id_cliente
  FROM compras
  WHERE fecha_compra >= '2023-05-01'
);
```

| nombre        | correo                 |
|---------------|------------------------|
| Ana Martínez  | ana.martinez@email.com |
| Luis Pérez    | luis.perez@email.com   |

## Materiales incluidos

- `database/schema.sql` y `database/data.sql`: Scripts de base de datos de ejemplo.
- `instructions.md`: Instrucciones de conexión y acceso.
- `solution-guide.md`: Guía de solución de referencia para docentes.
