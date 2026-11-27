\# E4. Registros de actividad de PostgreSQL



\## Objetivo



Identificar eventos relacionados con la ejecución de cambios en la base de datos `comercial`.



\## Fuente consultada



Archivo:



`C:\\Program Files\\PostgreSQL\\18\\data\\log\\postgresql-2026-11-26\_135747.log`



Se utilizó `Select-String` para localizar las operaciones relacionadas con la solicitud `CAM-2026-014`.



\## Eventos identificados



| Fecha y hora | Usuario | Base de datos | Evento |

|---|---|---|---|

| 2026-11-26 20:05:59.694 | postgres | comercial | ALTER TABLE public.clientes |

| 2026-11-26 20:06:28.036 | postgres | comercial | UPDATE gobierno.solicitudes\_cambio |



Ambos eventos aparecen asociados al proceso PostgreSQL 22508.



\## Interpretación



El primer evento corresponde a la modificación estructural de `public.clientes`, mediante la incorporación de la columna `canal\_alta`.



El segundo evento corresponde a la actualización del estado de la solicitud de cambio a `ejecutada`.



Los registros permiten relacionar temporalmente la ejecución del cambio con la actualización de su solicitud.



\## Limitaciones



No existe una tabla de auditoría de cambios de clientes ni un disparador que almacene los valores anteriores y nuevos de cada registro.



La configuración `log\_statement = mod` permite registrar modificaciones, pero no constituye un historial estructurado completo de todos los cambios.



\## Resultado



Se encontraron registros de actividad relacionados con la solicitud `CAM-2026-014`. La evidencia permite identificar las operaciones, el usuario, la base de datos y sus marcas de tiempo, sin incluir datos personales de clientes.

