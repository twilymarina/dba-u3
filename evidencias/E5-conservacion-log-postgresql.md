\# E5. Conservación del extracto del log PostgreSQL



\## Objetivo



Conservar una muestra de los registros de actividad de PostgreSQL y comprobar su integridad mediante una huella digital SHA256.



\## Archivos generados



\- `E5-extracto-log-redactado.txt`: contiene dos eventos relacionados con la solicitud CAM-2026-014.

\- `E5-hash.sha256`: contiene la huella SHA256 del extracto.



\## Eventos conservados



1\. 2026-11-26 20:05:59.694: modificación de la estructura de `public.clientes` mediante `ALTER TABLE`.

2\. 2026-11-26 20:06:28.036: actualización del estado de la solicitud de cambio mediante `UPDATE`.



\## Verificación de integridad



Algoritmo utilizado: SHA256.



Huella calculada:



`ECB53650BA4C26580F4181D153972A745A2008A0D82D0B8E7276E53FD50BC327`



Se comparó el resultado de `Get-FileHash` con el valor almacenado en `E5-hash.sha256`. Ambos coinciden.



\## Protección de la información



Se exportó únicamente una muestra de eventos técnicos. No se incluyó el archivo de log completo porque puede contener información sensible o datos personales.



\## Resultado



El extracto quedó conservado y su integridad fue comprobada mediante SHA256. Esta evidencia corresponde a una muestra de actividad, no a una auditoría completa de todas las operaciones de PostgreSQL.

