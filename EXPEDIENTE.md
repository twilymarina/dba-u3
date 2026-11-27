## 14. Reflexión final

Durante este laboratorio pude trabajar con PostgreSQL y MongoDB para revisar cómo se administran los accesos, cómo se registran las operaciones y qué información se puede conservar como evidencia.

Una de las cosas más importantes que identifiqué fue que tener registros del servidor no significa necesariamente que exista una auditoría completa. En el caso de PostgreSQL pude localizar operaciones realizadas sobre la base de datos, pero no fue posible recuperar todos los valores anteriores y nuevos de los registros de clientes. En MongoDB también pude comparar los privilegios de los usuarios y consultar el perfilador, aunque la información disponible tiene limitaciones.

También encontré problemas de calidad en los datos, como correos duplicados o inválidos, RFC incompletos y edades fuera de rango. Esto me permitió ver que el gobierno de datos no consiste solamente en proteger el acceso, sino también en mantener información confiable y documentar quién es responsable de ella.

Considero que una de las principales mejoras pendientes sería implementar una auditoría más completa de los cambios realizados en los datos, además de formalizar las autorizaciones, los respaldos y las pruebas de restauración.

En general, la práctica me ayudó a entender la importancia de conservar evidencias verificables y reconocer las limitaciones de las herramientas utilizadas, en lugar de asumir que todos los cambios pueden rastrearse automáticamente.