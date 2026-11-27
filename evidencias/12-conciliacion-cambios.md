\# Actividad 7. Conciliación de cambios



\## 1. Solicitud registrada



Se revisó la solicitud de cambio `CAM-2026-014` almacenada en `gobierno.solicitudes\_cambio`.



| Campo | Resultado |

|---|---|

| Folio | CAM-2026-014 |

| Descripción | Agregar la columna canal\_alta a public.clientes |

| Solicitante | app\_ventas |

| Autorizador | postgres |

| Estado | ejecutada |

| Fecha de solicitud | 2026-11-26 20:05:11 |

| Fecha de ejecución | 2026-11-26 20:06:28 |



\## 2. Cambio identificado en la bitácora



En el registro de PostgreSQL se identificó la sentencia:



```sql

ALTER TABLE public.clientes

ADD COLUMN canal\_alta VARCHAR(30);

```



También se identificó la actualización de la solicitud para cambiar su estado a `ejecutada`.



\## 3. Verificación de estructura



Se consultó `information\_schema.columns` para comprobar que la columna estuviera presente.



Resultado:



| Columna | Tipo de dato | Longitud |

|---|---|---|

| canal\_alta | character varying | 30 |



La consulta devolvió una fila, por lo que se confirmó que la columna existe con la longitud solicitada.



\## 4. Resultado de la conciliación



La solicitud, la sentencia registrada en la bitácora y la estructura actual de la tabla coinciden.



El cambio se encuentra ejecutado y verificado. No fue necesario volver a ejecutar la modificación ni generar una solicitud duplicada.



\## 5. Observaciones



La evidencia disponible permite relacionar la solicitud con la modificación estructural y comprobar el resultado actual. La trazabilidad se apoya en el registro de cambios de PostgreSQL y en la tabla de solicitudes de gobierno.

