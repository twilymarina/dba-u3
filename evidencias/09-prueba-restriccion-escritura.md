\# Evidencia 09. Restricción de escritura



Se inició sesión con el usuario soporte\_ana y se verificó

su autenticación mediante connectionStatus.



El usuario tiene asignado el rol read sobre la base comercial.



Se intentó actualizar el documento con \_id: 3 de la colección clientes,

cambiando la ciudad a Guasave.



Resultado:



MongoServerError\[Unauthorized]



MongoDB rechazó la operación porque el usuario no cuenta con

permisos de actualización.



Conclusión:



La prueba confirma que el control de acceso basado en roles

(RBAC) funciona correctamente y restringe las operaciones

de acuerdo con los privilegios asignados.

