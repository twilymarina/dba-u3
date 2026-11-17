01\. Edición y limitación de auditoría



Se verificó la instalación de MongoDB mediante el comando buildInfo.



Versión: 7.0.48



Edición: MongoDB Community



Módulos: \[]



Autenticación: habilitada mediante --auth.



Autorización: habilitada.



Al consultar el parámetro auditAuthorizationSuccess, MongoDB devolvió el siguiente error:



MongoServerError\[InvalidOptions]: no option found to get



Esto demuestra que el parámetro de auditoría consultado no está disponible en nuestra instalación. Por lo tanto, no contamos con la auditoría nativa de MongoDB Enterprise y tendremos que utilizar mecanismos alternativos de trazabilidad, como el Database Profiler y los registros del servidor.

