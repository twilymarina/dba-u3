\# Actividad 8. Conservación de evidencias



\## Objetivo

Exportar los registros disponibles de MongoDB Community y calcular sus huellas digitales para comprobar su integridad.



\## 1. Estado del perfilador

Se consultó `db.getProfilingStatus()` y se obtuvo:



\- Nivel: 1

\- `slowms`: 100

\- `sampleRate`: 1

\- Filtro: operaciones `insert`, `remove` y `update`.



Esta configuración corresponde al estado observado durante la práctica. No se realizó una prueba de reinicio para comprobar su persistencia.



\## 2. Exportación de system.profile

Se exportaron los documentos disponibles de `system.profile` mediante `EJSON.stringify()`.



Archivo generado: `system-profile-final.json`.



Tamaño: 2,120 bytes.



\## 3. Exportación de la bitácora global

Se obtuvo el contenido disponible mediante `db.adminCommand({ getLog: "global" })` y se guardó en formato JSON.



Archivo generado: `bitacora-mongod-global.json`.



Tamaño: 444,318 bytes.



\## 4. Huellas digitales SHA-256



| Archivo | SHA-256 |

|---|---|

| system-profile-final.json | A79A2B593A2C07516B2084B2D0A017A6B8134EB67722D0F98EA787FDEC0A431F |

| bitacora-mongod-global.json | 71CF0400AE18F9CB7DA1DD9F7B13E65DEDA1D1BB080B4B3262EF7209A18E2E7A |



Las huellas se guardaron en `hashes-conservacion.sha256`.



\## 5. Verificación

Se ejecutó nuevamente `Get-FileHash` sobre ambos archivos. Los resultados coincidieron con las huellas almacenadas.



Esto permite detectar modificaciones posteriores en los archivos exportados.



\## 6. Análisis y limitaciones

\- Las exportaciones conservan los registros disponibles al momento de realizarlas.

\- La bitácora obtenida mediante `getLog` corresponde a los eventos que MongoDB mantiene disponibles en memoria; no debe considerarse un archivo histórico permanente.

\- El perfilador y sus filtros deben revisarse después de reiniciar el servidor, ya que su configuración puede ser temporal.

\- Las huellas SHA-256 permiten comprobar la integridad de los archivos, pero por sí solas no demuestran quién los generó ni cuándo.



\## Conclusión

Se exportaron los registros disponibles de MongoDB Community y se calcularon sus huellas SHA-256. La verificación confirmó que los archivos no cambiaron entre el cálculo inicial y la comprobación posterior.

