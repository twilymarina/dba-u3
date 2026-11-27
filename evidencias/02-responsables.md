\# Actividad 2. Responsables de los datos



\## Objetivo



Identificar los responsables de la información almacenada en la base de datos `comercial`, estableciendo las funciones del propietario, custodio técnico y usuarios.



\## 1. Propietario de los datos



\*\*Área responsable:\*\* Gerencia Comercial.



Es responsable de la información de los clientes, de establecer los criterios para su uso y de autorizar correcciones cuando se detecten datos incorrectos, incompletos o duplicados.



También debe validar los datos que se utilizan en los procesos comerciales.



\## 2. Custodio técnico



\*\*Responsable:\*\* Administrador de bases de datos (DBA).



Se encarga de administrar PostgreSQL, mantener la disponibilidad de la base de datos, gestionar permisos, realizar respaldos y aplicar los cambios autorizados.



El DBA no debe modificar información comercial por decisión propia, sino ejecutar los cambios que hayan sido revisados y autorizados.



\## 3. Usuarios de los datos



| Usuario o área | Función |

|---|---|

| `app\_ventas` | Consultar y actualizar información necesaria para las operaciones de ventas. |

| `soporte\_ana` | Consultar información para actividades de soporte. |

| Personal de ventas | Capturar y verificar los datos de los clientes. |



\## 4. Responsabilidades principales



\- Gerencia Comercial: validar la información y autorizar correcciones.

\- DBA: proteger, administrar y mantener la base de datos.

\- Personal de ventas: registrar información correcta y reportar errores.

\- Soporte: consultar la información únicamente para las actividades autorizadas.



\## 5. Relación con la calidad de datos



Durante la revisión de `public.clientes` se encontraron posibles duplicados, RFC incompletos, correos con formato inválido y una edad fuera del rango permitido.



La Gerencia Comercial debe validar estos casos y determinar cuáles datos deben corregirse. El DBA será responsable de aplicar los cambios autorizados y conservar la evidencia correspondiente.



\## 6. Conclusión



La separación de responsabilidades permite evitar modificaciones no autorizadas y mantener un mejor control de la información. El propietario decide sobre la validez de los datos, mientras que el custodio técnico se encarga de su administración y protección.

