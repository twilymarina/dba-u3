\# Evidencia 06. Verificación de autenticación



Se ejecutó el comando connectionStatus para verificar la identidad

del usuario conectado a MongoDB.



Resultado:



\- Usuario: app\_ventas

\- Base de datos: comercial

\- Rol: readWrite

\- Estado: autenticación exitosa (ok: 1)



La consulta confirma que el usuario app\_ventas está autenticado

y cuenta con permisos de lectura y escritura en la base comercial.



\# Limitaciones de la evidencia



La prueba confirma que `app\_ventas` pudo autenticarse correctamente en la base de datos `comercial` y que cuenta con el rol `readWrite`.



Sin embargo, esta evidencia no incluye dos intentos fallidos de autenticación ni permite demostrar su registro en los eventos `ACCESS` del servidor. Por lo tanto, la actividad de análisis de accesos queda documentada parcialmente.

