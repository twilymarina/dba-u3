-- LAB-03 - Actividad 3
-- Diccionario de datos de public.clientes
-- PostgreSQL 18.6

-- 1. Descripción de la tabla.

COMMENT ON TABLE public.clientes IS
'Contiene la información general de los clientes de la empresa.';

-- 2. Descripción de las columnas.

COMMENT ON COLUMN public.clientes.id IS
'Identificador unico de cada cliente.';

COMMENT ON COLUMN public.clientes.nombre IS
'Nombre completo del cliente.';

COMMENT ON COLUMN public.clientes.correo IS
'Direccion de correo electronico del cliente.';

COMMENT ON COLUMN public.clientes.telefono IS
'Numero telefonico de contacto del cliente.';

COMMENT ON COLUMN public.clientes.rfc IS
'Registro Federal de Contribuyentes del cliente.';

COMMENT ON COLUMN public.clientes.edad IS
'Edad del cliente expresada en años.';

COMMENT ON COLUMN public.clientes.ciudad IS
'Ciudad de residencia del cliente.';

COMMENT ON COLUMN public.clientes.codigo_postal IS
'Codigo postal correspondiente al domicilio del cliente.';

COMMENT ON COLUMN public.clientes.fecha_alta IS
'Fecha en que se registro el cliente en el sistema.';

COMMENT ON COLUMN public.clientes.canal_alta IS
'Canal mediante el cual se registro al cliente.';

-- 3. Consultar el diccionario de datos.

SELECT
    c.column_name,
    c.data_type,
    c.character_maximum_length,
    c.is_nullable,
    col_description(
        format('%I.%I', c.table_schema, c.table_name)::regclass,
        c.ordinal_position
    ) AS descripcion
FROM information_schema.columns c
WHERE c.table_schema = 'public'
  AND c.table_name = 'clientes'
ORDER BY c.ordinal_position;