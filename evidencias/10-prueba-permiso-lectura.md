\# Evidencia 10. Prueba de permiso de lectura



Se ejecutó una consulta mediante el usuario soporte\_ana

sobre la colección clientes.



Comando utilizado:



db.clientes.findOne({ \_id: 3 })



Resultado:



La consulta se ejecutó correctamente y devolvió la información

del cliente con identificador 3 (María García).



Conclusión:



El usuario soporte\_ana puede consultar documentos de la base

comercial, pero no puede modificarlos debido a que tiene asignado

el rol read.

