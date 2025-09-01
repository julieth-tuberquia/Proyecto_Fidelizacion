CREATE DATABASE Fidelizacion_cliente;


USE Fidelizacion_Cliente;


CREATE TABLE Tipo_identificacion(
    Codigo_id INT PRIMARY KEY,
    Tipo VARCHAR(60) NOT NULL
);

CREATE TABLE Pais(
    Codigo_pais INT PRIMARY KEY,
    Nombre_pais VARCHAR(60) NOT NULL
);

CREATE TABLE Departamento(
    Codigo_departamento INT PRIMARY KEY,
    Nombre_departamento VARCHAR(60) NOT NULL,
    Codigo_pais INT NOT NULL,
    FOREIGN KEY (Codigo_pais) REFERENCES Pais(Codigo_pais)
);

CREATE TABLE Ciudad(
    Codigo_ciudad INT PRIMARY KEY,
    Nombre_ciudad VARCHAR(60) NOT NULL,
    Codigo_departamento INT NOT NULL,
    FOREIGN KEY (Codigo_departamento) REFERENCES Departamento(Codigo_departamento)
);

CREATE TABLE Marca(
    Codigo_marca INT PRIMARY KEY,
    Nombre_marca VARCHAR(60) NOT NULL
);

CREATE TABLE Cliente(
    Cedula INT PRIMARY KEY,
    Tipo_identificacion INT NOT NULL,
    Nombre_cliente VARCHAR(60) NOT NULL,
    Apellidos_cliente VARCHAR(60) NOT NULL,
    Direccion VARCHAR(100) NOT NULL,
    Codigo_ciudad INT NOT NULL,
    FOREIGN KEY (Tipo_identificacion) REFERENCES Tipo_identificacion(Codigo_id),
    FOREIGN KEY (Codigo_ciudad) REFERENCES Ciudad(Codigo_ciudad)
);

CREATE TABLE Marca_cliente(
    Cedula INT,
    Codigo_marca INT,
    PRIMARY KEY (Cedula, Codigo_marca),
    FOREIGN KEY (Cedula) REFERENCES Cliente(Cedula),
    FOREIGN KEY (Codigo_marca) REFERENCES Marca(Codigo_marca)
);


INSERT INTO Tipo_identificacion (Codigo_id, Tipo) VALUES
(1, 'Cédula de ciudadanía'),
(2, 'Tarjeta de identidad'),
(3, 'Cédula de extranjería'),
(4, 'Pasaporte'),
(5, 'NIT');

INSERT INTO Pais (Codigo_pais, Nombre_pais) VALUES
(1, 'Colombia'),
(2, 'Peru'),
(3, 'Costa rica'),
(4, 'Venezuela');

INSERT INTO Departamento (Codigo_departamento, Nombre_departamento, Codigo_pais) VALUES
-- Departamentos de Colombia
(1, 'Antioquia', 1),
(2, 'Arauca', 1),
(3, 'Atlántico', 1),
(4, 'Bolívar', 1),
(5, 'Boyacá', 1),
(6, 'Caldas', 1),
(7, 'Caquetá', 1),
(8, 'Casanare', 1),
(9, 'Cauca', 1),
(10, 'Cesar', 1),
(11, 'Chocó', 1),
-- Departamentos de Perú
(12, 'Amazonas', 2),
(13, 'Áncash', 2),
(14, 'Apurímac', 2),
(15, 'Arequipa', 2),
(16, 'Ayacucho', 2),
(17, 'Cajamarca', 2),
(18, 'Callao', 2),
(19, 'Cusco', 2),
(20, 'Huancavelica', 2),
(21, 'Huánuco', 2),
-- Provincias de Costa Rica
(22, 'Alajuela', 3),
(23, 'Cartago', 3),
(24, 'Guanacaste', 3),
(25, 'Heredia', 3),
(26, 'Limón', 3),
(27, 'Puntarenas', 3),
(28, 'San José', 3),
-- Estados de Venezuela
(29, 'Amazonas', 4),
(30, 'Anzoátegui', 4),
(31, 'Apure', 4),
(32, 'Aragua', 4),
(33, 'Barinas', 4),
(34, 'Bolívar', 4),
(35, 'Carabobo', 4),
(36, 'Cojedes', 4),
(37, 'Delta Amacuro', 4),
(38, 'Falcón', 4);

INSERT INTO Ciudad (Codigo_ciudad, Nombre_ciudad, Codigo_departamento) VALUES
-- Ciudades de Colombia
(1, 'Barranquilla', 1),  
(2, 'Bogotá', 1),         
(3, 'Bucaramanga', 1),    
(4, 'Cali', 1),           
(5, 'Cartagena',1),      
(6, 'Cúcuta', 1),        
(7, 'Ibagué', 1),         
(8, 'Medellín', 1),       
(9, 'Montería', 1),      
(10, 'Pereira', 1),       
-- Ciudades de Perú
(11, 'Arequipa', 2),     
(12, 'Ayacucho', 2),    
(13, 'Cajamarca', 2),   
(14, 'Chiclayo', 2),    
(15, 'Cusco', 2),        
(16, 'Huancayo', 2),    
(17, 'Iquitos', 2),      
(18, 'Lima', 2),         
(19, 'Puno', 2),        
(20, 'Trujillo', 2),     
-- Ciudades de Costa Rica
(21, 'Alajuela', 3),     
(22, 'Cartago', 3),      
(23, 'Ciudad Quesada (San Carlos)', 3), 
(24, 'Heredia', 3),      
(25, 'Liberia', 3),     
(26, 'Limón', 3),        
(27, 'Nicoya', 3),       
(28, 'Puntarenas', 3),  
(29, 'San Isidro de El General', 3), 
(30, 'San José',3),     
-- Ciudades de Venezuela
(31, 'Barquisimeto', 4), 
(32, 'Barcelona', 4),   
(33, 'Barinas', 4),     
(34, 'Caracas', 4),     
(35, 'Ciudad Guayana', 4),
(36, 'Cumaná', 4),      
(37, 'Maracaibo', 4),    
(38, 'Mérida', 4),       
(39, 'Maturín', 4),     
(40, 'Valencia', 4);     

INSERT INTO Marca (Codigo_marca, Nombre_marca) VALUES
(1, 'Americanino'),
(2, 'American Eagle'),
(3, 'Chevignon'),
(4, 'Esprit'),
(5, 'Naf Naf'),
(6, 'Rifle');