\# 02. Database Profiler



Se activó el Database Profiler en nivel 2 mediante `db.setProfilingLevel(2)`, con el objetivo de registrar todas las operaciones realizadas en la base de datos comercial.



Se ejecutaron dos consultas y una actualización sobre la colección clientes.



\## Resultados



\- Consulta por ciudad: encontró 2 documentos y examinó 5. Utilizó COLLSCAN y tardó 9 ms.

\- Consulta por identificador: encontró 1 documento y examinó 1. Utilizó IDHACK y tardó 10 ms.

\- Actualización del cliente con ID 3: encontró 1 documento, pero no modificó ninguno porque se estableció el mismo teléfono que ya tenía. Tardó 5 ms.



\## Datos de trazabilidad



Los registros del profiler contienen información como:



\- Fecha y hora de la operación (`ts`).

\- Tipo de operación (`op`).

\- Colección afectada (`ns`).

\- Usuario autenticado (`user`).

\- Dirección del cliente (`client`).

\- Aplicación de origen (`appName`).

\- Tiempo de ejecución (`millis`).



\## Observación



El Database Profiler permite conocer las operaciones realizadas y algunos datos del contexto de ejecución. Sin embargo, es una herramienta orientada al análisis de rendimiento y no sustituye un sistema de auditoría de seguridad, ya que no proporciona por sí sola una bitácora completa e inmutable de las acciones de los usuarios.

