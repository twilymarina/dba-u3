# POL-06 — Política de cambios en producción

## Objetivo
Establecer un proceso de autorización, ejecución y verificación de cambios en los sistemas de bases de datos, reduciendo el riesgo de modificaciones no autorizadas, pérdida de información o interrupciones del servicio.

## Alcance
Aplica a los cambios realizados en los ambientes de desarrollo, pruebas y producción de los sistemas PostgreSQL y MongoDB del proyecto.

Se consideran cambios las modificaciones en estructuras de bases de datos, tablas, colecciones, índices, usuarios, roles, privilegios, configuraciones y registros almacenados.

## Regla
Todo cambio que se realice en producción deberá contar con una solicitud documentada y aprobada por el propietario del dato o responsable autorizado antes de su ejecución. La solicitud deberá indicar el motivo, los elementos afectados y el resultado esperado.

Antes de ejecutar el cambio, el DBA deberá revisar su alcance y verificar que exista un respaldo o mecanismo de recuperación adecuado. Durante la ejecución deberá utilizar una cuenta autorizada y conservar los registros disponibles de las operaciones realizadas.

Después del cambio, el DBA deberá comprobar que la modificación se haya aplicado correctamente, documentar el resultado y registrar cualquier problema detectado. Las operaciones de modificación de privilegios deberán revisarse mensualmente mediante la comparación de las solicitudes aprobadas con los registros disponibles de GRANT y REVOKE.

## Responsable
- **Gerencia Comercial:** autoriza los cambios que afectan los datos y la operación del negocio.
- **DBA:** revisa, ejecuta y verifica los cambios técnicos en las bases de datos.
- **Desarrolladores o responsables de aplicaciones:** justifican y documentan los cambios que requieren modificaciones en los sistemas.
- **Auditoría interna:** revisa las solicitudes aprobadas y los registros de las operaciones realizadas.

## Excepciones
Los cambios urgentes necesarios para resolver incidentes que afecten la disponibilidad, seguridad o integridad de los datos podrán ejecutarse sin completar previamente el proceso ordinario de autorización, siempre que la situación esté justificada.

El DBA deberá documentar el motivo, las operaciones realizadas y los resultados, además de solicitar la validación posterior del responsable correspondiente.

## Evidencia
Se consideran evidencias relacionadas con esta política:

- Bitácoras de PostgreSQL ubicadas en el directorio de registros del servidor, donde se registran operaciones de modificación y sentencias ejecutadas.
- `evidencias/03-bitacora-mongod.md`: documenta la revisión de la bitácora del servidor MongoDB.
- `evidencias/07-privilegios-app-ventas.md`: documenta los privilegios del usuario de ventas.
- `evidencias/07-privilegios-control-compensatorio.md`: documenta el control compensatorio relacionado con los privilegios.
- `evidencias/08-privilegios-soporte.md`: documenta los privilegios del usuario de soporte.
- `evidencias/05-conservacion.md`: establece los periodos de conservación de los registros.

Actualmente no existe un registro formal que concentre todas las solicitudes y aprobaciones de cambios en producción. La Actividad 7 permitirá comenzar a documentar este proceso mediante la tabla `gobierno.solicitudes_cambio` en PostgreSQL.

## Revisión
La política deberá revisarse cada seis meses y cada vez que se modifique la infraestructura, los procedimientos de administración o la definición de los ambientes de trabajo.