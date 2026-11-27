\# Actividad 7. Registro y control de solicitudes de cambio



\## Objetivo



Registrar y controlar los cambios realizados en la estructura de una base de datos, documentando su solicitud, autorización, ejecución y resultado.



\## 1. Creación del esquema de gobierno



Se creó el esquema `gobierno` en la base de datos `comercial`, utilizando el usuario administrador `postgres`.



\## 2. Creación de la tabla de solicitudes



Se creó la tabla `gobierno.solicitudes\_cambio` con los siguientes campos:



\- Identificador de solicitud.

\- Folio único.

\- Descripción y motivo.

\- Solicitante y autorizador.

\- Estado de la solicitud.

\- Fechas de solicitud, aprobación y ejecución.

\- Resultado del cambio.



También se agregó una restricción CHECK para controlar los estados permitidos: pendiente, aprobada, rechazada y ejecutada.



\## 3. Registro de solicitud



Se registró la solicitud `CAM-2026-014` con la siguiente información:



\- Solicitante: `app\_ventas`.

\- Autorizador: `postgres`.

\- Estado inicial: aprobada.

\- Cambio solicitado: agregar la columna `canal\_alta` a `public.clientes`.



\## 4. Ejecución del cambio



Se ejecutó la siguiente instrucción:



```sql

ALTER TABLE public.clientes

ADD COLUMN canal\_alta VARCHAR(30);

```



PostgreSQL confirmó la operación y la columna apareció en la estructura de la tabla.



\## 5. Actualización de la solicitud



Después de comprobar el cambio, se actualizó el registro de la solicitud:



\- Folio: `CAM-2026-014`.

\- Estado final: ejecutada.

\- Fecha de aprobación: 2026-11-26 20:05:11.

\- Fecha de ejecución: 2026-11-26 20:06:28.

\- Resultado: cambio ejecutado correctamente.



\## 6. Verificación



Se consultaron los registros de `public.clientes` y se comprobó que los siete clientes existentes permanecieron en la tabla.



La nueva columna `canal\_alta` aparece sin valores asignados (`NULL`), debido a que el cambio solicitado únicamente contemplaba agregar el campo, sin modificar los registros existentes.



\## Resultado



Se comprobó el funcionamiento del registro de solicitudes de cambio mediante un caso práctico. La solicitud quedó documentada, aprobada, ejecutada y vinculada con una modificación real de la estructura de la base de datos.

