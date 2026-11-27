\# E6. Evidencias de MongoDB



\## Objetivo



Documentar las instantáneas de privilegios y los registros disponibles del perfilador de MongoDB.



\## 1. Instantáneas de privilegios



Se consultó la colección `auditoria.instantaneas\_privilegios`, donde se encontraron dos documentos del usuario `app\_ventas`.



\- Antes del cambio (2026-11-17 05:16:39 UTC): tenía el rol `readWrite` sobre la base `comercial`.

\- Después del cambio (2026-11-17 05:18:12 UTC): tenía los roles `readWrite` y `dbAdmin` sobre `comercial`.



Los identificadores de las instantáneas son:



\- Antes: `6afbe33729b85ad858f670a6`.

\- Después: `6afbe39429b85ad858f670a7`.



\## 2. Privilegios actuales



Se consultaron los usuarios mediante `db.getUser()`.



\- `app\_ventas`: actualmente tiene el rol `readWrite` sobre `comercial`.

\- `soporte\_ana`: actualmente tiene el rol `read` sobre `comercial`.



La consulta actual confirma que `dbAdmin` ya no aparece asignado a `app\_ventas`. Sin embargo, las evidencias disponibles no permiten determinar el momento exacto ni quién realizó la revocación.



\## 3. Registros del perfilador



Se consultó `comercial.system.profile` y se encontraron 1 registro.



La muestra corresponde a una operación `update` sobre la colección `comercial.clientes`, con una duración de 5 milisegundos, registrada el 17 de noviembre de 2026 a las 04:23:55.648 UTC.



Por protección de datos personales, no se reprodujeron el número telefónico ni los valores contenidos en la actualización.



\## 4. Limitaciones



La colección `system.profile` registra operaciones según la configuración del perfilador, pero no constituye una auditoría completa de todas las acciones realizadas en MongoDB.



Las instantáneas permiten comparar los privilegios en dos momentos, pero no sustituyen una bitácora completa de autorizaciones y revocaciones.



\## Resultado



Se conservaron evidencias de dos estados de privilegios de `app\_ventas`, se verificaron los roles actuales de ambos usuarios y se identificó un registro de actividad del perfilador.



La información personal contenida en la operación se excluyó de esta documentación.

