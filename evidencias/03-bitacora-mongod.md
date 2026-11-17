\# 03. Bitácora del servidor mongod



Se consultaron los registros globales del servidor mediante `db.adminCommand({ getLog: "global" })`.



Posteriormente, se guardaron los últimos 100 registros del contenedor en el archivo `bitacora-mongod.log`.



\## Eventos identificados



\- NETWORK: registra conexiones aceptadas y cerradas.

\- ACCESS: muestra eventos relacionados con la autenticación.

\- Connection accepted: indica que se estableció una conexión con el servidor.

\- Connection ended: indica que una conexión terminó.

\- client metadata: muestra información del cliente, controlador y aplicación.

\- ctx: permite identificar el contexto de una conexión, por ejemplo, `conn1144`.

\- remote: muestra la dirección IP y el puerto del cliente.



\## Observación



Los registros del servidor permiten conocer eventos de conexión y actividad general de MongoDB. El identificador `ctx` ayuda a relacionar eventos de una misma conexión.



Sin embargo, estos registros no sustituyen una auditoría completa de seguridad ni garantizan por sí solos la trazabilidad de todos los cambios realizados sobre los datos.

