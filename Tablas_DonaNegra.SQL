-- =============================================
-- Base de Datos: Doña Negra Productos Artesanales
-- Versión 2.0 - Con correcciones implementadas
-- =============================================

-- 1. Tabla Proveedor
CREATE TABLE Proveedor (
    ID_proveedor INT PRIMARY KEY,
    nombre_empresa VARCHAR(100) NOT NULL,
    contacto_nombre VARCHAR(100),
    direccion VARCHAR(255),
    telefono VARCHAR(20),
    email VARCHAR(100)
);

-- 2. Tabla Tipo_Empleado (NUEVA - normalización)
CREATE TABLE Tipo_Empleado (
    ID_tipo_empleado INT PRIMARY KEY,
    nombre_tipo VARCHAR(20) NOT NULL UNIQUE CHECK (nombre_tipo IN ('vendedor', 'profesor', 'artesano')),
    descripcion TEXT,
    salario_base DECIMAL(10,2),
    horario_entrada TIME,
    horario_salida TIME
);

-- 3. Tabla Empleado (MODIFICADA - con FK a Tipo_Empleado)
CREATE TABLE Empleado (
    ID_empleado INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    ID_tipo_empleado INT NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100),
    fecha_contratacion DATE,
    FOREIGN KEY (ID_tipo_empleado) REFERENCES Tipo_Empleado(ID_tipo_empleado)
);

-- 4. Tabla Cliente
CREATE TABLE Cliente (
    ID_cliente INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    telefono VARCHAR(20),
    fecha_registro DATE DEFAULT CURRENT_DATE
);

-- 5. Tabla Insumo
CREATE TABLE Insumo (
    ID_insumo INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    unidad_medida VARCHAR(20),
    stock INT DEFAULT 0,
    stock_minimo INT DEFAULT 5,
    precio_unitario DECIMAL(10,2),
    ID_proveedor INT NOT NULL,
    FOREIGN KEY (ID_proveedor) REFERENCES Proveedor(ID_proveedor)
);

-- 6. Tabla Artesanía (productos)
CREATE TABLE Artesania (
    ID_artesania INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    tiempo_fabricacion_horas INT,
    ID_empleado INT NOT NULL,
    FOREIGN KEY (ID_empleado) REFERENCES Empleado(ID_empleado)
);

-- 7. Tabla Curso (servicios)
CREATE TABLE Curso (
    ID_curso INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    duracion_horas INT,
    cupo_maximo INT DEFAULT 10,
    fecha_inicio DATE,
    fecha_fin DATE,
    ID_empleado INT NOT NULL,
    FOREIGN KEY (ID_empleado) REFERENCES Empleado(ID_empleado)
);

-- 8. Tabla Venta (para artesanías)
CREATE TABLE Venta (
    ID_venta INT PRIMARY KEY,
    fecha DATE NOT NULL DEFAULT CURRENT_DATE,
    total DECIMAL(10,2),
    ID_empleado INT NOT NULL,
    ID_cliente INT NOT NULL,
    FOREIGN KEY (ID_empleado) REFERENCES Empleado(ID_empleado),
    FOREIGN KEY (ID_cliente) REFERENCES Cliente(ID_cliente)
);

-- 9. Tabla Detalle_Venta
CREATE TABLE Detalle_Venta (
    ID_venta INT,
    ID_artesania INT,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) GENERATED ALWAYS AS (cantidad * precio_unitario) STORED,
    PRIMARY KEY (ID_venta, ID_artesania),
    FOREIGN KEY (ID_venta) REFERENCES Venta(ID_venta) ON DELETE CASCADE,
    FOREIGN KEY (ID_artesania) REFERENCES Artesania(ID_artesania) ON DELETE RESTRICT
);

-- 10. Tabla Inscripcion_Curso (NUEVA - equivalente a Venta para cursos)
CREATE TABLE Inscripcion_Curso (
    ID_inscripcion INT PRIMARY KEY,
    ID_curso INT NOT NULL,
    ID_cliente INT NOT NULL,
    ID_empleado INT NOT NULL, -- empleado que gestionó la inscripción
    fecha_inscripcion DATE NOT NULL DEFAULT CURRENT_DATE,
    precio_pagado DECIMAL(10,2) NOT NULL,
    estado VARCHAR(20) DEFAULT 'activa' CHECK (estado IN ('activa', 'completada', 'cancelada')),
    FOREIGN KEY (ID_curso) REFERENCES Curso(ID_curso) ON DELETE RESTRICT,
    FOREIGN KEY (ID_cliente) REFERENCES Cliente(ID_cliente),
    FOREIGN KEY (ID_empleado) REFERENCES Empleado(ID_empleado),
    UNIQUE (ID_curso, ID_cliente) -- Un cliente no puede inscribirse 2 veces al mismo curso
);

-- 11. Tabla Requiere (Artesanía - Insumo)
CREATE TABLE Requiere (
    ID_artesania INT,
    ID_insumo INT,
    cantidad_necesaria DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (ID_artesania, ID_insumo),
    FOREIGN KEY (ID_artesania) REFERENCES Artesania(ID_artesania) ON DELETE CASCADE,
    FOREIGN KEY (ID_insumo) REFERENCES Insumo(ID_insumo) ON DELETE CASCADE
);

-- 12. Tabla Utiliza (Curso - Insumo)
CREATE TABLE Utiliza (
    ID_curso INT,
    ID_insumo INT,
    cantidad_necesaria DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (ID_curso, ID_insumo),
    FOREIGN KEY (ID_curso) REFERENCES Curso(ID_curso) ON DELETE CASCADE,
    FOREIGN KEY (ID_insumo) REFERENCES Insumo(ID_insumo) ON DELETE CASCADE
);


-- =============================================
-- DATOS DE EJEMPLO
-- =============================================

-- Insertar tipos de empleado
INSERT INTO Tipo_Empleado (ID_tipo_empleado, nombre_tipo, descripcion, salario_base) VALUES
(1, 'vendedor', 'Atiende clientes y gestiona ventas', 350000.00),
(2, 'profesor', 'Dicta cursos de cerámica', 400000.00),
(3, 'artesano', 'Fabrica piezas de cerámica', 380000.00);

-- Insertar proveedores
INSERT INTO Proveedor (ID_proveedor, nombre_empresa, contacto_nombre, telefono, email) VALUES
(1, 'Cerámicas del Litoral', 'Juan Pérez', '343-4123456', 'contacto@ceramicaslitoral.com'),
(2, 'Insumos Artesanales SA', 'María González', '343-4567890', 'ventas@insumosartesanales.com');

-- Insertar empleados
INSERT INTO Empleado (ID_empleado, nombre, apellidos, ID_tipo_empleado, email, fecha_contratacion) VALUES
(1, 'Laura', 'Martínez', 1, 'laura.martinez@donegra.com', '2023-01-15'),
(2, 'Carlos', 'Rodríguez', 2, 'carlos.rodriguez@donegra.com', '2023-02-01'),
(3, 'Ana', 'López', 3, 'ana.lopez@donegra.com', '2023-03-10');

-- Insertar clientes
INSERT INTO Cliente (ID_cliente, nombre, apellidos, email, telefono) VALUES
(1, 'Sofía', 'Fernández', 'sofia.fernandez@email.com', '343-1234567'),
(2, 'Martín', 'Gómez', 'martin.gomez@email.com', '343-7654321');

-- Insertar insumos
INSERT INTO Insumo (ID_insumo, nombre, unidad_medida, stock, stock_minimo, precio_unitario, ID_proveedor) VALUES
(1, 'Arcilla blanca', 'kg', 50, 10, 450.00, 1),
(2, 'Esmalte azul', 'litro', 8, 5, 1200.00, 2),
(3, 'Pinceles', 'unidad', 15, 5, 350.00, 2);

-- Insertar cursos
INSERT INTO Curso (ID_curso, nombre, descripcion, precio, duracion_horas, cupo_maximo, fecha_inicio, ID_empleado) VALUES
(1, 'Cerámica Nivel Inicial', 'Introducción a técnicas básicas', 15000.00, 20, 8, '2025-11-05', 2);

-- Insertar artesanías
INSERT INTO Artesania (ID_artesania, nombre, descripcion, precio, stock, tiempo_fabricacion_horas, ID_empleado) VALUES
(1, 'Taza artesanal', 'Taza de cerámica pintada a mano', 3500.00, 10, 3, 3),
(2, 'Plato decorativo', 'Plato de 25cm con diseño único', 5000.00, 5, 5, 3);

-- Insertar inscripción a curso
INSERT INTO Inscripcion_Curso (ID_inscripcion, ID_curso, ID_cliente, ID_empleado, fecha_inscripcion, precio_pagado) VALUES
(1, 1, 1, 1, '2025-10-28', 15000.00);

-- Insertar venta
INSERT INTO Venta (ID_venta, fecha, total, ID_empleado, ID_cliente) VALUES
(1, '2025-10-28', 7000.00, 1, 2);

INSERT INTO Detalle_Venta (ID_venta, ID_artesania, cantidad, precio_unitario) VALUES
(1, 1, 2, 3500.00);