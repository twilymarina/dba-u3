# POL-01 — Política de acceso

## Objetivo

Establecer reglas para solicitar, aprobar, asignar y revisar los accesos a las bases de datos, evitando que los usuarios tengan permisos superiores a los necesarios para realizar sus actividades.

## Alcance

Aplica a las bases de datos `comercial` de PostgreSQL y MongoDB, incluyendo las cuentas administrativas y las cuentas utilizadas por las aplicaciones y el personal de soporte.

## Regla

Toda solicitud de acceso deberá indicar el usuario, la finalidad y los permisos requeridos. El propietario del dato o responsable autorizado deberá aprobarla antes de que el DBA realice la asignación.

Los permisos se otorgarán conforme a la función del usuario y bajo el principio de mínimo privilegio. El DBA revisará los privilegios al menos cada tres meses y cuando exista un cambio de funciones o una baja de personal.

## Responsable

- **Propietario del dato:** Gerencia Comercial, responsable de autorizar el acceso a la información de clientes.
- **Custodio:** DBA, responsable de crear cuentas, asignar permisos y mantener la configuración.
- **Usuario:** Personal de ventas, soporte o aplicaciones que utiliza los datos de acuerdo con sus permisos.

## Excepciones

Los accesos de emergencia podrán autorizarse por el responsable designado cuando exista una necesidad operativa justificada. El DBA deberá documentar el motivo, los permisos otorgados y el tiempo durante el cual se mantendrán.

## Evidencia

- `evidencias/06-autenticacion.md`: evidencia de autenticación de usuarios en MongoDB.
- `evidencias/07-privilegios-app-ventas.md`: evidencia de privilegios de la cuenta `app_ventas`.
- `evidencias/08-privilegios-soporte.md`: evidencia de privilegios de la cuenta `soporte_ana`.
- `evidencias/09-prueba-restriccion-escritura.md`: prueba de restricción de escritura.
- `evidencias/10-prueba-permiso-lectura.md`: prueba de permiso de lectura.
- Matriz de responsables y permisos elaborada en la Actividad 2.

Estas evidencias demuestran la configuración y el comportamiento de los permisos. Actualmente no se cuenta con un registro independiente de todas las solicitudes y aprobaciones de acceso.

## Revisión

La política se revisará cada tres meses y cuando se modifique la estructura de usuarios, roles o responsabilidades.