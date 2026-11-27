\# E3. Revisión de disparadores de PostgreSQL



\## Objetivo



Verificar si existen disparadores asociados a la tabla `public.clientes` para registrar modificaciones.



\## Consulta realizada



Se consultó la vista `pg\_trigger`, excluyendo los disparadores internos del sistema.



\## Resultado



La consulta devolvió cero filas.



No se encontraron disparadores definidos por el usuario sobre `public.clientes`.



\## Interpretación



Actualmente no existe un trigger asociado a la tabla que registre automáticamente las operaciones de inserción, actualización o eliminación en una tabla de auditoría.



PostgreSQL cuenta con registros generales de modificaciones mediante `log\_statement = mod`, pero estos no sustituyen una auditoría estructurada de los valores anteriores y nuevos de cada registro.



\## Limitación identificada



No existe una tabla `auditoria.cambios\_clientes` ni un mecanismo basado en triggers para conservar el historial de modificaciones de clientes.



\## Resultado



Se confirma la ausencia de disparadores de auditoría en `public.clientes` al 26 de noviembre de 2026. Este hallazgo deberá considerarse en las recomendaciones del expediente.

