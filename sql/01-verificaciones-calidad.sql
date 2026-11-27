-- LAB-03 - Actividad 1
-- Verificaciones de calidad de datos en public.clientes
-- No se realizan modificaciones ni eliminaciones.

-- 1. Identificar posibles correos duplicados
-- considerando espacios y diferencias entre mayúsculas y minúsculas.

SELECT lower(trim(correo)) AS correo_normalizado,
       count(*) AS registros,
       string_agg(id::text, ', ') AS ids
FROM public.clientes
WHERE correo IS NOT NULL
GROUP BY lower(trim(correo))
HAVING count(*) > 1;

-- 2. Identificar RFC ausentes o con formato inválido.

SELECT id, nombre, rfc
FROM public.clientes
WHERE rfc IS NULL
   OR rfc !~ '^[A-ZÑ&]{3,4}[0-9]{6}[A-Z0-9]{3}$'
ORDER BY id;

-- 3. Identificar correos ausentes o con formato inválido.

SELECT id, nombre, correo
FROM public.clientes
WHERE correo IS NULL
   OR correo !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'
ORDER BY id;

-- 4. Identificar edades fuera del rango permitido.

SELECT id, nombre, edad
FROM public.clientes
WHERE edad IS NOT NULL
  AND (edad < 18 OR edad > 120)
ORDER BY id;

-- 5. Revisar completitud de teléfono y RFC.

SELECT
    count(*) AS total_clientes,
    count(*) FILTER (WHERE telefono IS NULL) AS sin_telefono,
    count(*) FILTER (WHERE rfc IS NULL) AS sin_rfc
FROM public.clientes;