

CREATE TABLE IF NOT EXISTS Categorias (
  id_categoria INTEGER PRIMARY KEY,
  nombre_categoria VARCHAR(100) NOT NULL
);

-- Inserción de las 3 categorías requeridas
INSERT INTO Categorias (id_categoria, nombre_categoria) VALUES
  (1, 'Entradas'),
  (2, 'Platos Fuertes'),
  (3, 'Bebidas');

  
-- Consulta para verificar las categorías insertadas
SELECT * FROM Categorias;
