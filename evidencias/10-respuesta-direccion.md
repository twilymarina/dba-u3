\# Actividad 10. Respuesta a Dirección



\## Asunto: Resultado de la investigación sobre el cambio de RFC de María García



Después de revisar los registros disponibles en MongoDB Community, se presentan los siguientes resultados:



\### 1. ¿Quién realizó el cambio del RFC?



No fue posible identificar con certeza al usuario que realizó el cambio. MongoDB Community no cuenta con auditoría nativa completa y los registros revisados no proporcionaron evidencia suficiente para atribuir la modificación a una cuenta específica.



Aunque se comprobó que `app\_ventas` puede realizar operaciones de lectura y escritura, esto no demuestra que dicha cuenta haya realizado el cambio del RFC.



\### 2. ¿Cuándo se realizó y desde qué aplicación?



No se pudo determinar la fecha y hora exactas ni la aplicación responsable del cambio. Los registros disponibles permitieron observar conexiones y operaciones capturadas por el perfilador, pero no se encontró evidencia suficiente que relacionara una operación de modificación del RFC con el incidente.



En algunas operaciones de prueba se identificó `mongosh 2.14.2` como aplicación cliente. Esto no permite atribuirle el cambio investigado.



\### 3. ¿Cuál era el valor anterior del RFC?



No fue posible recuperar el valor anterior del RFC mediante las evidencias disponibles. El perfilador solo conserva las operaciones que captura mientras se encuentra configurado y activo; no permite recuperar automáticamente cambios que no fueron registrados.



\### 4. ¿Se modificaron recientemente los privilegios de app\_ventas?



Durante esta práctica se comprobó que `app\_ventas` tenía inicialmente el rol `readWrite` sobre `comercial`. Posteriormente se agregó temporalmente `dbAdmin` como prueba controlada, se guardaron instantáneas antes y después del cambio y finalmente se retiró el permiso adicional.



La consulta a `system.profile` no mostró el cambio de privilegios. Por lo tanto, las pruebas realizadas demuestran que es posible comparar estados mediante instantáneas, pero no permiten determinar si hubo modificaciones de privilegios relacionadas con el incidente original.



\## Conclusión



Con las evidencias disponibles no es posible atribuir el cambio del RFC a una persona o aplicación, establecer su fecha exacta ni recuperar su valor anterior.



La práctica permitió identificar limitaciones de trazabilidad en MongoDB Community. Como medidas de mejora se recomienda conservar registros de forma periódica, mantener el perfilador configurado de acuerdo con las necesidades de auditoría, generar instantáneas de privilegios y restringir los cambios administrativos a personal autorizado.



También se recomienda evaluar una solución con capacidades de auditoría nativa si la organización necesita identificar con mayor precisión quién realizó cada operación y cuándo.

