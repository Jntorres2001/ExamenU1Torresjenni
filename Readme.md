#  Examen Práctico U1: Implementación de Sistema Híbrido (SQL/NoSQL)

## Nombre: Jennifer Torres

Este proyecto, **GastroApp**, implementa un sistema híbrido de base de datos para la gestión de menús de restaurante.  
Combina **SQL (relacional)** para manejar datos estructurados como categorías, y **MongoDB (NoSQL)** para almacenar platos con atributos variables como tamaño, alérgenos o si son veganos.

> Este examen integra modelado relacional y de documentos, validación con JSON Schema y operaciones CRUD completas.

---

##  Estructura del Proyecto

| Archivo | Descripción |
|----------|-------------|
| `1_schema_sql.sql` | Contiene la creación de la tabla `Categorias` e inserción de registros base (estructura SQL). |
| `2_operaciones_mongo.mongodb` | Script de `mongosh` con la creación de colección `platos`, validación con `$jsonSchema` e inserciones flexibles. |
| `3_analisis.md` | Documento de análisis y justificación del uso de MongoDB frente a SQL. |

 Carpeta adicional: `capturas/`  
Incluye imágenes de ejecución en **MongoDB Compass**, **mongosh** y **VS Code** mostrando las operaciones realizadas.

---

## Parte 1 – Base de Datos Relacional (SQL)

La parte relacional usa **MySQL o PostgreSQL** para manejar datos estructurados de categorías fijas.

###  Tabla: Categorías

```sql
CREATE TABLE IF NOT EXISTS Categorias (
  id_categoria INTEGER PRIMARY KEY,
  nombre_categoria VARCHAR(100) NOT NULL
);

INSERT INTO Categorias (id_categoria, nombre_categoria) VALUES
  (1, 'Entradas'),
  (2, 'Platos Fuertes'),
  (3, 'Bebidas');
```
## Operaciones CRUD
| Tipo           | Comando                                                                         | Descripción                                       |
| -------------- | ------------------------------------------------------------------------------- | ------------------------------------------------- |
| Create | `db.platos.insertMany([...])`                                                   | Inserta varios platos con diferentes estructuras. |
| Read   | `db.platos.find({ es_alcoholica: { $exists: true }, precio: { $lt: 5 } })`      | Busca solo bebidas con precio menor a 5.          |
| Update | `db.platos.updateOne({ nombre_plato: "Bebida 1" }, { $inc: { precio: 0.50 } })` | Incrementa el precio de la Bebida 1.              |
| Delete | *(opcional)* `db.platos.deleteOne({ nombre_plato: "Bebida 2" })`                | Ejemplo de eliminación simple.                    |

## Capturas de Pantalla
  Se creó una tabla llamada `Categorias` con tres registros fijos:

![Vista de MongoDB Compass](./capturas/Screenshot_2.png)

1. El comando `use("gastroApp")` ejecutado correctamente. 
![Vista de MongoDB Compass](./capturas/operacion1.png)

2. La creación de la colección `platos` sin errores.  

![Vista de MongoDB Compass](./capturas/opracion2.png)

3. Inserciones de los tres platos.

![Vista de MongoDB Compass](./capturas/tres%20plaros.png)

4. Resultado del `db.platos.find().pretty()` mostrando los documentos.  

![Vista de MongoDB Compass](./capturas/operacion%206.png)

5. Resultado de la consulta de bebidas con precio menor a 5. 

![Vista de MongoDB Compass](./capturas/operacion%205.png)


## Pregunta:
 ` ¿Por qué fue una buena decisión de arquitectura usar MongoDB para los platos en lugar de seguir usando SQL? (Justifique basado en los campos alergenos, tamano_ml, etc.).`

 Usar MongoDB para los platos fue una buena decisión de arquitectura porque permite manejar información con estructura flexible. Cada tipo de plato tiene atributos distintos: por ejemplo, una bebida puede tener tamano_ml y es_alcoholica, mientras que un plato fuerte necesita un arreglo de alergenos, y un postre puede tener el campo es_vegano. En una base de datos SQL esto requeriría muchas columnas vacías o tablas adicionales, haciendo el modelo más rígido y difícil de mantener.

Con MongoDB, cada documento puede adaptarse a las características específicas del plato sin perder coherencia. Además, el uso de validación con $jsonSchema garantiza que todos los platos conserven los campos básicos (nombre_plato, precio, id_categoria) pero sigan siendo flexibles en los atributos opcionales. Esto hace que la solución sea más escalable, sencilla y natural para datos heterogéneos.


## Conclusión
La implementación híbrida en GastroApp demuestra cómo combinar el control estructurado de SQL con la flexibilidad de MongoDB.
Gracias al uso de validaciones JSON Schema, relaciones lógicas entre colecciones y operaciones CRUD, se logra un sistema escalable, coherente y fácil de mantener.