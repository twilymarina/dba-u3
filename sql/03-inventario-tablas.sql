-- Actividad 4. Inventario de datasets en PostgreSQL
-- Base de datos: comercial
-- Motor instalado: PostgreSQL 18.6

-- 1. Identificar las tablas existentes fuera de los esquemas del sistema.
SELECT
    table_schema,
    table_name,
    table_type
FROM information_schema.tables
WHERE table_schema NOT IN ('pg_catalog', 'information_schema')
ORDER BY table_schema, table_name;

-- 2. Consultar las columnas de las tablas de interes.
SELECT
    table_schema,
    table_name,
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE (table_schema = 'public' AND table_name = 'clientes')
   OR (table_schema = 'gobierno' AND table_name = 'solicitudes_cambio')
ORDER BY table_schema, table_name, ordinal_position;

-- 3. Comprobar si existe una tabla de auditoria de cambios a clientes.
SELECT
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_schema = 'auditoria'
   OR table_name ILIKE '%cambio%'
   OR table_name ILIKE '%bitacora%'
ORDER BY table_schema, table_name;