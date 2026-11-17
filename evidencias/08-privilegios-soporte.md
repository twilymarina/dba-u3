\# Evidencia 08. Privilegios de soporte\_ana



Se consultó la información del usuario soporte\_ana mediante

usersInfo con showPrivileges: true.



Resultados:



\- Usuario: soporte\_ana

\- Base de datos: comercial

\- Rol asignado: read

\- Roles heredados: read

\- Autenticación: SCRAM-SHA-1 y SCRAM-SHA-256



El usuario cuenta con permisos de consulta, pero no tiene

permisos de inserción, actualización o eliminación de documentos.



Comparación:



\- app\_ventas: readWrite.

\- soporte\_ana: read.



Esta separación permite limitar las operaciones que puede realizar

cada usuario de acuerdo con sus responsabilidades.

