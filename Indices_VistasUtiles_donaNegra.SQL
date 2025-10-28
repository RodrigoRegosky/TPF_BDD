

-- =============================================
-- ÍNDICES para mejorar rendimiento
-- =============================================
CREATE INDEX idx_empleado_tipo ON Empleado(ID_tipo_empleado);
CREATE INDEX idx_venta_fecha ON Venta(fecha);
CREATE INDEX idx_inscripcion_fecha ON Inscripcion_Curso(fecha_inscripcion);
CREATE INDEX idx_inscripcion_curso ON Inscripcion_Curso(ID_curso);
CREATE INDEX idx_insumo_stock ON Insumo(stock);

-- =============================================
-- VISTAS ÚTILES
-- =============================================

-- Vista: Cursos con cantidad de inscriptos
CREATE VIEW v_cursos_inscriptos AS
SELECT
    c.ID_curso,
    c.nombre AS curso,
    c.cupo_maximo,
    COUNT(ic.ID_inscripcion) AS inscriptos_actuales,
    c.cupo_maximo - COUNT(ic.ID_inscripcion) AS cupos_disponibles,
    c.precio,
    e.nombre || ' ' || e.apellidos AS profesor
FROM Curso c
LEFT JOIN Inscripcion_Curso ic ON c.ID_curso = ic.ID_curso AND ic.estado = 'activa'
LEFT JOIN Empleado e ON c.ID_empleado = e.ID_empleado
GROUP BY c.ID_curso, c.nombre, c.cupo_maximo, c.precio, e.nombre, e.apellidos;

-- Vista: Insumos por debajo del stock mínimo
CREATE VIEW v_insumos_criticos AS
SELECT
    i.ID_insumo,
    i.nombre,
    i.stock,
    i.stock_minimo,
    p.nombre_empresa AS proveedor,
    p.telefono AS telefono_proveedor
FROM Insumo i
JOIN Proveedor p ON i.ID_proveedor = p.ID_proveedor
WHERE i.stock <= i.stock_minimo;

-- Vista: Ventas totales por empleado
CREATE VIEW v_ventas_por_empleado AS
SELECT
    e.ID_empleado,
    e.nombre || ' ' || e.apellidos AS empleado,
    te.nombre_tipo AS tipo,
    COUNT(DISTINCT v.ID_venta) AS total_ventas,
    COALESCE(SUM(v.total), 0) AS monto_total_vendido
FROM Empleado e
JOIN Tipo_Empleado te ON e.ID_tipo_empleado = te.ID_tipo_empleado
LEFT JOIN Venta v ON e.ID_empleado = v.ID_empleado
GROUP BY e.ID_empleado, e.nombre, e.apellidos, te.nombre_tipo;
