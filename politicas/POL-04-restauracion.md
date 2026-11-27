# POL-04 — Política de restauración de bases de datos

## Objetivo
Establecer las condiciones para recuperar bases de datos y registros a partir de respaldos disponibles, reduciendo el riesgo de pérdida de información y evitando restauraciones no autorizadas o que afecten la operación del sistema.

## Alcance
Aplica a las bases de datos PostgreSQL y MongoDB del sistema `comercial`, así como a sus respaldos, exportaciones de bitácoras y archivos de evidencia relacionados.

## Regla
Toda restauración deberá contar con una solicitud justificada y autorización previa de Gerencia Comercial o del responsable designado. El DBA será responsable de ejecutar la restauración y verificar que la información recuperada corresponda al respaldo seleccionado y que la base de datos pueda utilizarse correctamente.

Antes de restaurar, se deberá identificar el respaldo disponible, su fecha, su integridad y el alcance de la información que se pretende recuperar. Cuando sea posible, la recuperación deberá probarse primero en un ambiente distinto de producción para evitar afectar los datos en operación.

Después de la restauración, el DBA documentará el resultado, la fecha, el respaldo utilizado, los sistemas afectados y cualquier diferencia detectada.

## Responsable
- **Gerencia Comercial:** autoriza la restauración y determina su necesidad de acuerdo con el impacto operativo.
- **DBA:** selecciona el respaldo, ejecuta la restauración y verifica el resultado.
- **Auditoría interna:** revisa la evidencia de la restauración y comprueba que se haya seguido el proceso autorizado.

## Excepciones
En una emergencia que comprometa la disponibilidad o integridad de los datos, el DBA podrá iniciar las acciones urgentes necesarias para recuperar el servicio cuando no sea posible obtener autorización previa.

La situación deberá justificarse y notificarse a Gerencia Comercial lo antes posible. La intervención y sus resultados deberán quedar documentados para su revisión posterior.

## Evidencia
Se consideran evidencias relacionadas con esta política:

- `evidencias/mongo_data_backup.tar.gz`: respaldo puntual del volumen de datos de MongoDB realizado antes de las acciones de recuperación.
- `evidencias/08-conservacion.md`: documentación de la exportación y conservación de registros de MongoDB.
- `evidencias/hashes-conservacion.sha256`: huellas SHA-256 de los archivos exportados.
- `docker-compose.yml`: configuración utilizada para desplegar el servicio MongoDB.

Actualmente no existe un registro formal de solicitudes y autorizaciones de restauración ni evidencia de pruebas periódicas de recuperación para ambos motores. Estos controles deberán incorporarse posteriormente.

## Revisión
La política deberá revisarse cada seis meses y después de una restauración importante, un incidente de pérdida de información o un cambio significativo en la infraestructura.

**Nota:** El procedimiento técnico para realizar y verificar restauraciones se definirá en la Unidad V.