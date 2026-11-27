\# Actividad 3. Diccionario de datos



\## Objetivo



Documentar la estructura de la tabla `public.clientes` mediante comentarios en PostgreSQL y generar un archivo CSV con los nombres, tipos y descripciones de sus columnas.



\## 1. Estructura de la tabla



Se consultó la vista `information\_schema.columns` para identificar la estructura real de la tabla.



La tabla contiene 10 columnas:



| Columna | Tipo de dato | Longitud | Permite NULL |

|---|---|---:|---|

| id | bigint | — | No |

| nombre | character varying | 120 | No |

| correo | character varying | 150 | No |

| telefono | character varying | 20 | Sí |

| rfc | character varying | 13 | Sí |

| edad | integer | — | Sí |

| ciudad | character varying | 80 | Sí |

| codigo\_postal | character varying | 10 | Sí |

| fecha\_alta | date | — | Sí |

| canal\_alta | character varying | 30 | Sí |



\## 2. Comentarios del diccionario



Se utilizaron las instrucciones `COMMENT ON TABLE` y `COMMENT ON COLUMN` para agregar descripciones a la tabla y sus diez columnas.



Posteriormente, se consultó `col\_description()` para verificar que los comentarios estuvieran registrados correctamente.



Durante la actividad se detectó un problema de codificación en algunos caracteres. Se revisó la codificación del servidor y del cliente, y se actualizaron las descripciones para evitar caracteres incorrectos.



\## 3. Archivo generado



Se exportó el diccionario de datos en formato CSV:



`evidencias/diccionario-clientes.csv`



El archivo contiene:



\- Nombre de la columna.

\- Tipo de dato.

\- Longitud máxima.

\- Indicador de nulabilidad.

\- Descripción.



La exportación terminó con el resultado `COPY 10`, lo que confirma que se incluyeron las diez columnas.



\## 4. Script SQL



Las instrucciones utilizadas se encuentran en:



`sql/02-comentarios-diccionario.sql`



\## 5. Conclusión



La actividad permitió documentar la estructura de `public.clientes` y agregar descripciones directamente en PostgreSQL. El diccionario facilita la comprensión de los datos y puede servir como referencia para futuras actividades de administración y gobierno de datos.

