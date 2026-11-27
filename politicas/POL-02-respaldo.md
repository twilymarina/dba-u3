# POL-02 — Política de respaldo

## Objetivo

Establecer criterios para mantener copias de seguridad de las bases de datos y sus registros importantes, reduciendo el riesgo de pérdida de información ante fallas, errores humanos o incidentes de seguridad.

## Alcance

Aplica a la base de datos `comercial` de PostgreSQL y a las bases y colecciones relevantes de MongoDB, incluyendo los datos de clientes, los registros de auditoría, las solicitudes de cambio y las instantáneas de privilegios.

## Regla

Se deberá realizar un respaldo completo de las bases de datos al menos una vez al día. Los registros de auditoría y las evidencias relacionadas con cambios de privilegios deberán conservarse mediante exportaciones periódicas, de acuerdo con los plazos establecidos en POL-03.

El DBA será responsable de verificar que los archivos de respaldo existan, que su tamaño sea razonable y que no presenten errores de integridad. También deberá conservar un registro de la fecha, el resultado y la ubicación de cada respaldo.

La frecuencia podrá ajustarse de acuerdo con el volumen de información y la importancia de los datos, siempre que exista autorización del propietario del dato.

## Responsable

- **Propietario del dato:** Gerencia Comercial, responsable de determinar la importancia de la información y aceptar los criterios de respaldo.
- **Custodio:** DBA, responsable de realizar y verificar los respaldos.
- **Auditoría interna:** responsable de revisar que existan evidencias de ejecución y verificación.

## Excepciones

Los respaldos podrán modificarse temporalmente de frecuencia cuando exista una limitación técnica o una ventana de mantenimiento. La excepción deberá estar justificada y autorizada por el responsable correspondiente.

## Evidencia

- `evidencias/mongo_data_backup.tar.gz`: respaldo del volumen de datos de MongoDB realizado antes de la recuperación del contenedor.
- `evidencias/hashes-conservacion.sha256`: huellas SHA-256 de las exportaciones de conservación de MongoDB.
- `evidencias/08-conservacion.md`: documentación de exportación y verificación de integridad.

Estas evidencias corresponden a una copia de seguridad puntual y a exportaciones de registros. Actualmente no existe evidencia de una rutina automatizada de respaldos diarios para ambos motores.

## Revisión

La política se revisará cada seis meses o cuando cambien las bases de datos, la infraestructura o las necesidades de recuperación.

**Nota técnica:** El procedimiento para realizar, programar y verificar respaldos se definirá en la Unidad V.