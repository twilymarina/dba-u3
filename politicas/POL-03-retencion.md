# POL-03 — Política de retención de datos y bitácoras

## Objetivo
Establecer los periodos de conservación de los datos, registros de auditoría y bitácoras de los sistemas de bases de datos, con el fin de mantener evidencia suficiente para revisiones, investigaciones e identificación de cambios no autorizados.

## Alcance
Aplica a las bases de datos PostgreSQL y MongoDB del sistema `comercial`, incluyendo los datos de clientes, registros de actividad, bitácoras, perfiles de consultas, respaldos y evidencias generadas durante las actividades de auditoría.

## Regla
Los registros deberán conservarse durante los periodos establecidos en `evidencias/05-conservacion.md`. Al concluir cada periodo, el DBA verificará si existe alguna investigación, incidente o requerimiento que justifique prolongar su conservación antes de gestionar su eliminación.

Cuando exista una investigación o revisión pendiente, los registros relacionados deberán mantenerse disponibles hasta que el responsable correspondiente autorice su liberación. La eliminación de registros vencidos deberá quedar documentada.

## Responsable
- **Gerencia Comercial:** autoriza los criterios generales de conservación y las excepciones relacionadas con los datos del negocio.
- **DBA:** administra los periodos de conservación, verifica los registros y ejecuta las acciones autorizadas.
- **Auditoría interna:** revisa que los periodos se cumplan y que no se eliminen evidencias necesarias para una investigación.

## Excepciones
Los periodos podrán ampliarse cuando exista una investigación de seguridad, una revisión de auditoría o un requerimiento institucional pendiente. La excepción deberá estar justificada y autorizada por Gerencia Comercial o el responsable correspondiente.

No se permitirá eliminar registros relacionados con un incidente mientras la investigación continúe abierta.

## Evidencia
Se consideran evidencias de cumplimiento:

- `evidencias/05-conservacion.md`: establece los periodos de conservación propuestos para los registros.
- `evidencias/08-conservacion.md`: documenta la exportación de registros de MongoDB y la generación de huellas SHA-256.
- `evidencias/hashes-conservacion.sha256`: contiene las huellas digitales utilizadas para comprobar la integridad de los archivos exportados.
- Bitácoras de PostgreSQL ubicadas en el directorio de registros del servidor.
- Archivos exportados de MongoDB, como `system-profile-final.json` y `bitacora-mongod-global.json`.

Actualmente no existe una bitácora histórica completa de todas las operaciones de MongoDB ni una tabla `auditoria.cambios_clientes` en PostgreSQL. Su disponibilidad deberá considerarse en futuras mejoras.

## Revisión
La política deberá revisarse cada seis meses o cuando se modifiquen los sistemas, los requisitos de auditoría o los periodos de conservación establecidos.