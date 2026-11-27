# POL-05 — Política de uso de datos sensibles

## Objetivo
Proteger la información de los clientes contra consultas, modificaciones o divulgaciones no autorizadas, reduciendo el riesgo de exposición de datos personales y uso indebido de la información.

## Alcance
Aplica a los datos almacenados en las bases de datos PostgreSQL y MongoDB del sistema `comercial`, especialmente a la información de identificación y contacto de los clientes, como nombres, correos electrónicos, teléfonos y RFC.

También aplica a los usuarios administrativos, aplicaciones y personal de soporte que tengan acceso a dichos sistemas.

## Regla
El acceso a datos personales deberá limitarse a los usuarios que necesiten consultarlos para realizar sus funciones. Toda consulta o modificación que involucre información sensible deberá tener una finalidad laboral justificada y utilizar los permisos mínimos necesarios.

El DBA deberá mantener los mecanismos de registro disponibles para identificar las conexiones y operaciones realizadas. Cuando se detecte una consulta, modificación o acceso inusual, deberá notificarse al responsable correspondiente para su revisión.

## Responsable
- **Gerencia Comercial:** autoriza los usos de información de clientes y determina qué personal necesita acceder a ella.
- **DBA:** administra los permisos, mantiene la configuración de registros y atiende las revisiones técnicas.
- **Personal de ventas y soporte:** utiliza la información únicamente para las actividades autorizadas y evita compartirla con personas no autorizadas.
- **Auditoría interna:** revisa los registros disponibles y reporta posibles accesos indebidos.

## Excepciones
El acceso extraordinario a datos personales podrá autorizarse cuando exista una necesidad operativa, administrativa o de investigación debidamente justificada.

La excepción deberá contar con autorización del responsable correspondiente y limitarse a los datos y al tiempo estrictamente necesarios. En situaciones de emergencia, el acceso deberá documentarse y revisarse posteriormente.

## Evidencia
Se consideran evidencias relacionadas con esta política:

- `evidencias/06-autenticacion.md`: documenta la autenticación de usuarios en MongoDB.
- `evidencias/07-privilegios-app-ventas.md`: documenta los permisos asignados al usuario de ventas.
- `evidencias/08-privilegios-soporte.md`: documenta los permisos asignados al usuario de soporte.
- `evidencias/09-prueba-restriccion-escritura.md`: demuestra una restricción de escritura.
- `evidencias/10-prueba-permiso-lectura.md`: demuestra el acceso de lectura autorizado.
- `evidencias/05-conservacion.md`: establece los periodos propuestos para conservar registros y evidencias.
- `evidencias/08-conservacion.md`: documenta la exportación de registros de MongoDB y sus huellas digitales.

Actualmente existen mecanismos de registro de actividad en ambos motores, pero no se cuenta con una trazabilidad histórica completa de todas las consultas realizadas por cada usuario. Tampoco existe una tabla `auditoria.cambios_clientes` en PostgreSQL. Estas limitaciones deberán considerarse en futuras mejoras.

## Revisión
La política deberá revisarse cada seis meses o cuando se incorporen nuevos tipos de datos personales, usuarios, aplicaciones o mecanismos de acceso.