
--2. Proponga al menos 6 consultas complejas en las que se utilicen operaciones avanzadas (Join, exist, not exist, in, etc.)

-- Consulta 1: Clientes que compraron artesanías pero nunca se inscribieron a un curso
SELECT DISTINCT c.ID_cliente, c.nombre, c.apellidos, c.email
FROM Cliente c
JOIN Venta v ON c.ID_cliente = v.ID_cliente
WHERE NOT EXISTS (
    SELECT 1
    FROM Inscripcion_Curso ic
    WHERE ic.ID_cliente = c.ID_cliente
);

--Consulta 2: Artesanías que usan arcilla roja (ID_insumo = 4) y cuyo stock está por debajo del mínimo
SELECT a.ID_artesania, a.nombre, a.stock, a.stock_minimo
FROM Artesania a
JOIN Requiere r ON a.ID_artesania = r.ID_artesania
WHERE r.ID_insumo = 4  -- Arcilla roja
  AND a.stock < a.stock_minimo;

--Consulta 3: Empleados artesanos que fabrican al menos una artesanía cuyo precio supera los $20.000
SELECT e.ID_empleado, e.nombre, e.apellidos
FROM Empleado e
JOIN Tipo_Empleado te ON e.ID_tipo_empleado = te.ID_tipo_empleado
WHERE te.nombre_tipo = 'artesano'
  AND EXISTS (
      SELECT 1
      FROM Artesania a
      WHERE a.ID_empleado = e.ID_empleado
        AND a.precio > 20000
  );

--Consulta 4: Cursos cuyos insumos necesarios están por debajo del stock mínimo en al menos uno de ellos
SELECT DISTINCT c.ID_curso, c.nombre, c.fecha_inicio
FROM Curso c
WHERE EXISTS (
    SELECT 1
    FROM Utiliza u
    JOIN Insumo i ON u.ID_insumo = i.ID_insumo
    WHERE u.ID_curso = c.ID_curso
      AND i.stock < i.stock_minimo
);


--Consulta 5: Clientes que han comprado todas las artesanías de la categoría "Cuenco"
SELECT c.ID_cliente, c.nombre, c.apellidos
FROM Cliente c
WHERE NOT EXISTS (
    -- Cuencos que existen...
    SELECT a.ID_artesania
    FROM Artesania a
    WHERE a.nombre LIKE 'Cuenco %'
    EXCEPT
    -- ...y que el cliente NO ha comprado
    SELECT dv.ID_artesania
    FROM Venta v
    JOIN Detalle_Venta dv ON v.ID_venta = dv.ID_venta
    WHERE v.ID_cliente = c.ID_cliente
);

--Consulta 6: Proveedores cuyos insumos no son utilizados en ningún curso ni en ninguna artesanía
SELECT p.ID_proveedor, p.nombre_empresa, p.email
FROM Proveedor p
WHERE NOT EXISTS (
    SELECT 1 FROM Insumo i
    JOIN Requiere r ON i.ID_insumo = r.ID_insumo
    WHERE i.ID_proveedor = p.ID_proveedor
)
AND NOT EXISTS (
    SELECT 1 FROM Insumo i
    JOIN Utiliza u ON i.ID_insumo = u.ID_insumo
    WHERE i.ID_proveedor = p.ID_proveedor
);


--3. Proponga una consulta que utilice tres tablas, contenga una condición de igualdad y una condición de rango (>, >=, <, <=, between). 
--Escriba el árbol de ejecución de la consulta en álgebra relacional y luego optimícelo. 
--Finalmente, escriba la nueva consulta SQL en base al árbol optimizado.


--Listar el nombre del cliente, el nombre de la artesanía comprada y el precio unitario de las ventas realizadas entre el 26 y el 28 de octubre de 2025, donde el precio unitario sea mayor a $5000.

--Consulta inicial
SELECT 
    c.nombre,
    dv.ID_artesania,
    dv.precio_unitario
FROM Cliente c
JOIN Venta v ON c.ID_cliente = v.ID_cliente
JOIN Detalle_Venta dv ON v.ID_venta = dv.ID_venta
WHERE v.fecha BETWEEN '2025-10-26' AND '2025-10-28'
  AND dv.precio_unitario > 5000;

--Consulta optimizada
WITH Ventas_Filtradas AS (
    SELECT ID_venta, ID_cliente
    FROM Venta
    WHERE fecha BETWEEN '2025-10-26' AND '2025-10-28'
),
Detalles_Filtrados AS (
    SELECT ID_venta, ID_artesania, precio_unitario
    FROM Detalle_Venta
    WHERE precio_unitario > 5000
)
SELECT 
    c.nombre,
    df.ID_artesania,
    df.precio_unitario
FROM Cliente c
JOIN Ventas_Filtradas vf ON c.ID_cliente = vf.ID_cliente
JOIN Detalles_Filtrados df ON vf.ID_venta = df.ID_venta;