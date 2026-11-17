\# Evidencia 05. Database Profiler



Se consultaron los registros del profiler filtrando las operaciones

realizadas por el usuario app\_ventas@comercial.



Se identificaron dos operaciones sobre la colección comercial.clientes:



1\. Una consulta (query) del documento con \_id: 3.

2\. Una operación de actualización (update) sobre el mismo documento,

&#x20;  intentando establecer la ciudad en Culiacán.



Ambas operaciones fueron registradas con un tiempo de ejecución

de 1 milisegundo.



Esto demuestra que el Database Profiler permite consultar operaciones

asociadas a un usuario y conocer información sobre las consultas y

actualizaciones ejecutadas. Sin embargo, no constituye una auditoría

de seguridad nativa.



\# Aclaración



La operación de actualización fue registrada por el profiler, pero no produjo una modificación efectiva en el documento (`modifiedCount: 0`). Esto demuestra que el profiler registra la ejecución de operaciones aunque estas no necesariamente cambien los datos.

