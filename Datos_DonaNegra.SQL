-- =============================================
-- DATOS DE EJEMPLO – Versión Final Corregida
-- Base de Datos: Doña Negra Productos Artesanales
-- =============================================

-- Insertar tipos de empleado
INSERT INTO Tipo_Empleado (ID_tipo_empleado, nombre_tipo, descripcion, salario_base, horario_entrada, horario_salida) VALUES
(1, 'vendedor', 'Atiende clientes y gestiona ventas', 350000.00, '09:00:00', '18:00:00'),
(2, 'profesor', 'Dicta cursos de cerámica', 400000.00, '10:00:00', '19:00:00'),
(3, 'artesano', 'Fabrica piezas de cerámica', 380000.00, '08:00:00', '17:00:00');

-- Insertar proveedores
INSERT INTO Proveedor (ID_proveedor, nombre_empresa, contacto_nombre, direccion, telefono, email) VALUES
(1, 'Minerales Argentinos SRL', 'Roberto Díaz', 'Av. Industrial 450, Santa Fe', '342-5551234', 'ventas@mineralesarg.com'),
(2, 'Pinturas y Esmaltes del Sur', 'Claudia Morales', 'Ruta 11 km 23, Paraná', '343-6667890', 'info@esmaltesdelsur.com.ar'),
(3, 'Arcillas del Norte', 'Elena Ruiz', 'Calle Artesanal 123, Rosario', '341-7778899', 'contacto@arcillasnorte.com'),
(4, 'Herramientas Creativas SA', 'Miguel Torres', 'Av. del Artesano 789, Córdoba', '351-8889900', 'ventas@herramientascreativas.com');

-- Insertar empleados
INSERT INTO Empleado (ID_empleado, nombre, apellidos, ID_tipo_empleado, telefono, email, fecha_contratacion) VALUES
(1, 'Diego', 'Sánchez', 3, '343-2223344', 'diego.sanchez@donegra.com', '2024-01-10'),
(2, 'Valeria', 'Gutiérrez', 2, '343-3334455', 'valeria.gutierrez@donegra.com', '2024-03-15'),
(3, 'Javier', 'Moreno', 1, '343-4445566', 'javier.moreno@donegra.com', '2024-02-20'),
(4, 'Carla', 'Díaz', 3, '343-5556677', 'carla.diaz@donegra.com', '2024-04-01'),
(5, 'Roberto', 'Méndez', 2, '343-6667788', 'roberto.mendez@donegra.com', '2024-05-10'),
(6, 'Natalia', 'Ríos', 1, '343-7778899', 'natalia.rios@donegra.com', '2024-06-15');

-- Insertar clientes (20)
INSERT INTO Cliente (ID_cliente, nombre, apellidos, email, telefono) VALUES
(1, 'Sofía', 'Fernández', 'sofia.fernandez@email.com', '343-1234567'),
(2, 'Martín', 'Gómez', 'martin.gomez@email.com', '343-7654321'),
(3, 'Lucía', 'Ramírez', 'lucia.ramirez@email.com', '343-2345678'),
(4, 'Tomás', 'Vega', 'tomas.vega@email.com', '343-8765432'),
(5, 'Camila', 'Ortiz', 'camila.ortiz@email.com', '343-3456789'),
(6, 'Federico', 'Silva', 'federico.silva@email.com', '343-9876543'),
(7, 'Elena', 'Castro', 'elena.castro@email.com', '343-1112233'),
(8, 'Lucas', 'Fuentes', 'lucas.fuentes@email.com', '343-2223344'),
(9, 'Isabel', 'Vargas', 'isabel.vargas@email.com', '343-3334455'),
(10, 'Mateo', 'Rojas', 'mateo.rojas@email.com', '343-4445566'),
(11, 'Ana', 'López', 'ana.lopez@email.com', '343-5556677'),
(12, 'Sebastián', 'Torres', 'sebastian.torres@email.com', '343-6667788'),
(13, 'Gabriela', 'Díaz', 'gabriela.diaz@email.com', '343-7778899'),
(14, 'Agustín', 'Pérez', 'agustin.perez@email.com', '343-8889900'),
(15, 'Valentina', 'Gómez', 'valentina.gomez@email.com', '343-9990011'),
(16, 'Joaquín', 'Martínez', 'joaquin.martinez@email.com', '343-1212345'),
(17, 'Renata', 'Sánchez', 'renata.sanchez@email.com', '343-2323456'),
(18, 'Benjamín', 'Herrera', 'benjamin.herrera@email.com', '343-3434567'),
(19, 'Camila', 'Ruiz', 'camila.ruiz@email.com', '343-4545678'),
(20, 'Tomás', 'Silva', 'tomas.silva@email.com', '343-5656789');

-- Insertar insumos
INSERT INTO Insumo (ID_insumo, nombre, unidad_medida, stock, stock_minimo, precio_unitario, ID_proveedor) VALUES
(1, 'Arcilla blanca', 'kg', 50, 10, 450.00, 1),
(2, 'Esmalte azul', 'litro', 8, 5, 1200.00, 2),
(3, 'Pinceles', 'unidad', 15, 5, 350.00, 2),
(4, 'Arcilla roja', 'kg', 40, 10, 420.00, 1),
(5, 'Esmalte verde', 'litro', 6, 5, 1250.00, 4),
(6, 'Rodillo de madera', 'unidad', 8, 3, 2200.00, 3),
(7, 'Espátula cerámica', 'unidad', 12, 4, 850.00, 3),
(8, 'Barniz incoloro', 'litro', 10, 5, 1100.00, 4);

-- Insertar cursos
INSERT INTO Curso (ID_curso, nombre, descripcion, precio, duracion_horas, cupo_maximo, fecha_inicio, fecha_fin, ID_empleado) VALUES
(1, 'Cerámica Intermedia: Torno', 'Técnicas avanzadas en torno alfarero', 22000.00, 30, 6, '2025-11-15', '2025-12-20', 5),
(2, 'Decoración con Esmaltes', 'Aprende a combinar colores y técnicas de esmaltado', 18000.00, 16, 10, '2025-12-01', '2025-12-15', 2),
(3, 'Cerámica Nivel Inicial', 'Introducción a técnicas básicas', 15000.00, 20, 8, '2025-11-05', '2025-11-30', 2);

-- Insertar artesanías (25)
INSERT INTO Artesania (ID_artesania, nombre, descripcion, precio, stock, tiempo_fabricacion_horas, ID_empleado) VALUES
(1, 'Taza artesanal', 'Taza de cerámica pintada a mano', 3500.00, 10, 3, 1),
(2, 'Plato decorativo', 'Plato de 25cm con diseño único', 5000.00, 5, 5, 1),
(3, 'Jarrón mediano', 'Jarrón con esmalte azul y detalles dorados', 8500.00, 4, 8, 4),
(4, 'Cenicero artesanal', 'Cenicero con textura rústica', 2200.00, 12, 2, 1),
(5, 'Set de 4 tazas', 'Tazas coordinadas con diseño floral', 12000.00, 3, 10, 4),
(6, 'Mate', 'Mate de cerámica con diseño tradicional', 3000.00, 8, 2, 1),
(7, 'Juego mate y plato', 'Set completo: mate + plato decorado', 5000.00, 5, 4, 3),
(8, 'Cuenco chico', 'Cuenco para postre o snacks', 3000.00, 10, 2, 1),
(9, 'Cuenco mediano', 'Ideal para sopas o cereales', 5000.00, 7, 3, 4),
(10, 'Cuenco grande', 'Para paellas o ensaladas', 7000.00, 4, 5, 4),
(11, 'Maceta chica', 'Para suculentas o plantitas pequeñas', 2500.00, 12, 1, 1),
(12, 'Maceta mediana', 'Para plantas de interior', 4000.00, 6, 2, 3),
(13, 'Maceta grande', 'Para árboles pequeños o plantas grandes', 6500.00, 3, 4, 4),
(14, 'Almohadón chico', 'Cojín decorativo con motivos cerámicos', 3000.00, 9, 3, 1),
(15, 'Almohadón mediano', 'Ideal para sillones o camas', 4500.00, 5, 4, 3),
(16, 'Almohadón grande', 'Para sofá o piso', 6000.00, 3, 5, 4),
(17, 'Porta sahumerio', 'Base cerámica para sahumerios', 2000.00, 15, 1, 1),
(18, 'Lámpara de sal', 'Lámpara con base de cerámica y sal rosa', 55000.00, 2, 10, 4),
(19, 'Caja de té - 4 divisiones', 'Organizador de té con 4 compartimentos', 28000.00, 4, 8, 3),
(20, 'Caja de té - 6 divisiones', 'Con 6 compartimentos para variedades', 30000.00, 3, 9, 4),
(21, 'Casita porta velas', 'Pequeña casa con espacio para vela', 27000.00, 5, 6, 3),
(22, 'Porta espirales', 'Soporte para inciensos en forma de espiral', 28000.00, 4, 7, 4),
(23, 'Juego de picada', 'Tablero + 4 cuencos + 1 taza para queso', 19000.00, 3, 12, 3),
(24, 'Juego de mate', 'Mate + bombilla + recipiente para yerba', 14000.00, 4, 6, 1),
(25, 'Centro de mesa - Esfera y maceta', 'Esfera decorativa sobre maceta', 45000.00, 2, 15, 4);

-- Insertar inscripciones a curso
INSERT INTO Inscripcion_Curso (ID_inscripcion, ID_curso, ID_cliente, ID_empleado, fecha_inscripcion, precio_pagado) VALUES
(1, 3, 1, 3, '2025-10-28', 15000.00),
(2, 1, 5, 6, '2025-10-26', 22000.00),
(3, 3, 6, 3, '2025-10-27', 15000.00),
(4, 2, 3, 6, '2025-10-28', 18000.00);

-- Insertar ventas (10, con totales correctos)
INSERT INTO Venta (ID_venta, fecha, total, ID_empleado, ID_cliente) VALUES
(1, '2025-10-28', 7000.00, 3, 2),
(2, '2025-10-25', 8500.00, 6, 3),
(3, '2025-10-27', 11400.00, 3, 4),
(4, '2025-10-26', 8500.00, 3, 7),
(5, '2025-10-26', 10000.00, 6, 8),
(6, '2025-10-27', 13500.00, 1, 9),
(7, '2025-10-27', 13500.00, 3, 10),
(8, '2025-10-28', 5000.00, 6, 11),
(9, '2025-10-28', 42000.00, 1, 12),
(10, '2025-10-29', 15000.00, 3, 13);

-- Insertar detalles de venta (22 registros)
INSERT INTO Detalle_Venta (ID_venta, ID_artesania, cantidad, precio_unitario) VALUES
(1, 1, 2, 3500.00),
(2, 3, 1, 8500.00),
(3, 1, 2, 3500.00),
(3, 4, 2, 2200.00),
(4, 6, 1, 3000.00),
(4, 8, 1, 3000.00),
(4, 11, 1, 2500.00),
(5, 7, 1, 5000.00),
(5, 14, 1, 3000.00),
(5, 17, 1, 2000.00),
(6, 9, 1, 5000.00),
(6, 12, 1, 4000.00),
(6, 15, 1, 4500.00),
(7, 10, 1, 7000.00),
(7, 13, 1, 6500.00),
(8, 17, 1, 2000.00),
(8, 8, 1, 3000.00),
(9, 24, 1, 14000.00),
(9, 22, 1, 28000.00),
(10, 13, 1, 6500.00),
(10, 16, 1, 6000.00),
(10, 11, 1, 2500.00);

-- Relación Requiere (Artesanía → Insumo)
INSERT INTO Requiere (ID_artesania, ID_insumo, cantidad_necesaria) VALUES
(1, 1, 0.6), (1, 2, 0.1), (1, 3, 1),
(2, 1, 1.0), (2, 2, 0.15), (2, 3, 1),
(3, 4, 2.2), (3, 2, 0.25), (3, 8, 0.1),
(4, 4, 0.7), (4, 5, 0.05), (4, 7, 1),
(5, 1, 2.4), (5, 2, 0.3), (5, 3, 2),
(6, 1, 0.5), (6, 2, 0.05), (6, 3, 1),
(7, 1, 0.8), (7, 2, 0.1), (7, 3, 2),
(8, 1, 0.4), (8, 2, 0.05), (8, 3, 1),
(9, 1, 0.7), (9, 5, 0.1), (9, 3, 1),
(10, 1, 1.2), (10, 2, 0.15), (10, 3, 2),
(11, 4, 0.6), (11, 7, 1), (11, 8, 0.05),
(12, 4, 1.0), (12, 7, 1), (12, 8, 0.1),
(13, 4, 2.0), (13, 7, 2), (13, 8, 0.2),
(14, 1, 0.9), (14, 2, 0.1), (14, 8, 0.1),
(15, 1, 1.3), (15, 5, 0.15), (15, 8, 0.15),
(16, 1, 1.8), (16, 2, 0.2), (16, 8, 0.2),
(17, 4, 0.3), (17, 7, 1), (17, 8, 0.02),
(18, 1, 2.5), (18, 2, 0.3), (18, 3, 3), (18, 8, 0.3),
(19, 1, 1.6), (19, 2, 0.2), (19, 3, 2), (19, 8, 0.2),
(20, 1, 2.0), (20, 5, 0.25), (20, 3, 3), (20, 8, 0.25),
(21, 1, 1.4), (21, 2, 0.15), (21, 3, 2), (21, 8, 0.15),
(22, 1, 1.2), (22, 5, 0.2), (22, 3, 2), (22, 8, 0.2),
(23, 1, 2.2), (23, 2, 0.25), (23, 3, 4), (23, 7, 2), (23, 8, 0.3),
(24, 1, 0.7), (24, 2, 0.1), (24, 3, 2), (24, 8, 0.1),
(25, 1, 2.8), (25, 4, 1.0), (25, 2, 0.3), (25, 5, 0.2), (25, 3, 4), (25, 8, 0.4);

-- Relación Utiliza (Curso → Insumo)
INSERT INTO Utiliza (ID_curso, ID_insumo, cantidad_necesaria) VALUES
(1, 4, 6.0), (1, 6, 3), (1, 7, 6),
(2, 2, 1.5), (2, 5, 1.5), (2, 3, 10), (2, 8, 1.0),
(3, 1, 4.0), (3, 3, 8), (3, 7, 4), (3, 8, 0.5);