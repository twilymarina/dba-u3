\# Actividad 4. Catálogo de datos



\## Objetivo



Identificar los principales conjuntos de datos utilizados en el laboratorio, indicando dónde se almacenan, qué información contienen y para qué se utilizan.



\## 1. Inventario de PostgreSQL



Base de datos: `comercial`  

Versión instalada: PostgreSQL 18.6.



| Esquema | Tabla | Descripción |

|---|---|---|

| public | clientes | Almacena la información general de los clientes. |

| gobierno | solicitudes\_cambio | Registra las solicitudes, autorizaciones y ejecuciones de cambios en la base de datos. |



La tabla `public.clientes` contiene información como identificador, nombre, correo, teléfono, RFC, edad, ciudad, código postal, fecha de alta y canal de alta.



La tabla `gobierno.solicitudes\_cambio` contiene el folio, descripción, motivo, solicitante, autorizador, estado y fechas relacionadas con cada cambio.



Se identificó la solicitud `CAM-2026-014`, relacionada con la incorporación de la columna `canal\_alta` a `public.clientes`. La solicitud aparece como ejecutada.



\### Registro de auditoría de clientes



Durante la revisión no se encontró una tabla `auditoria.cambios\_clientes`, ni una tabla de bitácora en el esquema `dba`.



Por lo tanto, no se identificó un dataset relacional dedicado al registro de modificaciones de los datos de clientes. Esta ausencia se considera una limitación del entorno.



\## 2. Inventario de MongoDB



Se revisaron las bases de datos y colecciones existentes.



| Base de datos | Colección | Registros | Descripción |

|---|---|---:|---|

| comercial | clientes | 5 documentos | Contiene registros de clientes en MongoDB. |

| comercial | system.profile | 1 documento | Almacena operaciones capturadas por el perfilador. |

| auditoria | instantaneas\_privilegios | 2 documentos | Conserva información de privilegios antes y después de un cambio. |



La colección `auditoria.instantaneas\_privilegios` contiene dos instantáneas del usuario `app\_ventas`, identificadas como `antes\_del\_cambio` y `despues\_del\_cambio`. En ellas se observa que después del cambio se agregó el rol `dbAdmin`, además del rol `readWrite` que ya tenía.



La colección `comercial.system.profile` permite consultar operaciones capturadas por el perfilador, pero no representa una auditoría completa de todas las operaciones realizadas.



\## 3. Observaciones



\- PostgreSQL cuenta con una tabla para administrar solicitudes de cambio, pero no se encontró una tabla específica para auditar modificaciones de clientes.

\- MongoDB conserva instantáneas de privilegios que permiten comparar los permisos de los usuarios.

\- El perfilador de MongoDB contiene un registro en el momento de la revisión.

\- Los conjuntos de datos de clientes existen tanto en PostgreSQL como en MongoDB, por lo que es importante identificar claramente cuál es la fuente utilizada en cada actividad.

\- Las instantáneas de privilegios y los registros del perfilador cumplen funciones diferentes y no deben considerarse mecanismos equivalentes.



\## 4. Evidencia técnica



Las consultas utilizadas para identificar las tablas y columnas de PostgreSQL se encuentran en:



`sql/03-inventario-tablas.sql`



Las colecciones de MongoDB se verificaron mediante `show collections` y las cantidades de documentos mediante `countDocuments()`.



\## Conclusión



El inventario permitió identificar los principales conjuntos de datos del laboratorio en ambos motores. También permitió detectar que no existe un mecanismo relacional específico para registrar los cambios realizados sobre los clientes, por lo que esta situación deberá considerarse en el análisis de auditoría y gobierno de datos.

