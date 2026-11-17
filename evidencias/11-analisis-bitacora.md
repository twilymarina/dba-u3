\# Evidencia 11. Análisis de bitácora de MongoDB



\## Resultado observado



Se revisaron los eventos recientes del contenedor u3-mongo.



Se identificaron estas categorías:



\- NETWORK: conexiones aceptadas y cerradas.

\- ACCESS: conexiones que no realizaron autenticación.

\- WTCHKPT: operaciones de checkpoint de WiredTiger.



\## Interpretación



La bitácora permite observar eventos de conexión y actividad interna del motor. Sin embargo, las líneas revisadas no identifican usuarios autenticados ni muestran directamente los cambios realizados en documentos.



Por ello, se complementó el análisis con Database Profiler y las pruebas de autenticación y autorización de los usuarios app\_ventas y soporte\_ana.



\## Limitación



Los eventos observados no constituyen una auditoría completa de las operaciones sobre los datos.

