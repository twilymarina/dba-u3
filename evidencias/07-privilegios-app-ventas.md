\# Evidencia 07. Privilegios de app\_ventas



Se consultó la información del usuario app\_ventas mediante

usersInfo con showPrivileges: true.



Resultados:



\- Usuario: app\_ventas

\- Base de datos: comercial

\- Rol asignado: readWrite

\- Roles heredados: readWrite

\- Autenticación: SCRAM-SHA-1 y SCRAM-SHA-256



El usuario cuenta con privilegios de lectura y escritura sobre

la base comercial. También dispone de permisos adicionales,

como crear colecciones e índices y eliminar colecciones.



Esto permite identificar que el rol readWrite concede un conjunto

amplio de permisos, por lo que debe asignarse de acuerdo con las

necesidades reales de la aplicación.

