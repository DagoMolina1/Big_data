-- 1) Creamos la tabla regiones
CREATE TABLE regiones (
    id_region INTEGER PRIMARY KEY,
    nombre_region VARCHAR(100) NOT NULL UNIQUE
);

-- 2) Insertamos las regiones segun el codigo del ETL
INSERT INTO regiones (id_region, nombre_region) VALUES
(1, 'Region Eje Cafetero - Antioquia'),
(2, 'Region Centro Oriente'),
(3, 'Region Centro Sur'),
(4, 'Region Caribe'),
(5, 'Region Llano'),
(6, 'Region Pacifico');

-- 3) Agregar id_region a la tabla operaciones
ALTER TABLE operaciones
ADD COLUMN id_region INTEGER;

-- 4) Actualizar la informacion de la tabla operaciones usando la tabla departamentos
UPDATE operaciones o
SET id_region = d.codigo_region
FROM departamentos d
WHERE o.id_departamento = d.id_departamento;

-- 5) Agregar clave foranea
ALTER TABLE operaciones
ADD CONSTRAINT fk_operaciones_regiones
FOREIGN KEY (id_region)
REFERENCES regiones(id_region);

-- 6) Actualizar la vitsa para incluir a regiones
DROP VIEW vista_operaciones
CREATE VIEW vista_operaciones AS
SELECT  
        ope.id_registro,

        reg.nombre_region AS region,
        ope.id_region,

        dep.nombre as departamento, 
        ope.id_departamento, 

        mun.nombre as municipio,    
        ope.id_municipio,

        pro.nombre as producto,     
        ope.id_producto,

        ope.fecha,
        ope.cantidad, 
        pro.precio,
        ope.cantidad * pro.precio as venta,
        ope.estado

FROM public.operaciones ope

JOIN public.departamentos dep 
     ON dep.id_departamento = ope.id_departamento

JOIN public.municipios mun 
     ON mun.id_municipio = ope.id_municipio

JOIN public.productos pro 
     ON pro.id_producto = ope.id_producto

JOIN public.regiones reg
     ON reg.id_region = ope.id_region

ORDER BY dep.nombre, mun.nombre, pro.nombre;

