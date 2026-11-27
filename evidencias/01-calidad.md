\# Actividad 1. Diagnóstico de calidad de datos



\## Objetivo



Revisar la información almacenada en `public.clientes` para identificar posibles problemas de duplicidad, formato, validez y completitud de los datos.



\## 1. Alcance



Se analizaron los 7 registros existentes en la tabla `public.clientes`.



Las verificaciones se realizaron mediante consultas SQL de solo lectura. No se eliminaron ni modificaron registros.



\## 2. Resultados



\### C1. Posible duplicidad de clientes



Se identificaron dos registros con el mismo correo después de eliminar espacios y convertir el texto a minúsculas:



\- ID 1: Ana López.

\- ID 7: Ana López.

\- Correo normalizado: `ana.lopez@example.test`.



Esto indica una posible duplicidad que debe revisarse antes de decidir si los registros corresponden a la misma persona.



\### C2. RFC incompleto



El registro 7, correspondiente a Ana López, tiene el RFC `LOAA850315`, que no cumple con el formato esperado porque le faltan tres caracteres finales.



\### C3. RFC ausente



El registro 8, correspondiente a Jorge Díaz, no tiene RFC registrado.



\### C4. Correos con formato inválido



Se identificaron dos registros:



\- ID 7: el correo contiene un espacio al inicio.

\- ID 8: el correo `jorge.diaz@correo` no cumple con el formato esperado por la verificación.



\### C5. Edad fuera del rango permitido



El registro 8, correspondiente a Jorge Díaz, tiene una edad de -3 años. Se considera inválida porque el rango definido para esta revisión es de 18 a 120 años.



\## 3. Completitud



La consulta de completitud arrojó los siguientes resultados:



| Indicador | Resultado |

|---|---:|

| Total de clientes | 7 |

| Clientes sin teléfono | 0 |

| Clientes sin RFC | 1 |



La ausencia de RFC corresponde al registro 8, ya identificado en el hallazgo C3.



\## 4. Acciones propuestas



1\. Revisar los registros 1 y 7 para confirmar si corresponden al mismo cliente.

2\. Solicitar la validación del RFC del registro 7.

3\. Solicitar el RFC faltante del registro 8, si corresponde.

4\. Corregir los espacios del correo del registro 7 después de validar su información.

5\. Solicitar la revisión del correo y la edad del registro 8.

6\. Considerar restricciones de formato y validaciones para evitar que se repitan estos problemas.



\## 5. Responsables



\- \*\*Propietario del dato:\*\* Gerencia Comercial, responsable de validar la información de los clientes y autorizar correcciones.

\- \*\*Custodio técnico:\*\* DBA, responsable de mantener la base de datos y aplicar los cambios autorizados.

\- \*\*Usuarios:\*\* personal de ventas, responsable de capturar y verificar la información al registrar clientes.



\## 6. Evidencia



Las consultas utilizadas se encuentran en:



`sql/01-verificaciones-calidad.sql`



Los resultados se obtuvieron directamente de la base de datos PostgreSQL `comercial`, sin realizar modificaciones a los registros.



\## 7. Conclusión



La revisión permitió identificar problemas de duplicidad, formato y validez en algunos registros de clientes. Aunque no se encontraron clientes sin teléfono, sí existe un registro sin RFC. Se recomienda validar los datos con el área responsable antes de realizar correcciones y establecer controles para mejorar la calidad de la información.

