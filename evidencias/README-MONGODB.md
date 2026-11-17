# Evidencias del laboratorio LAB-02: Trazabilidad en MongoDB Community

Esta carpeta contiene las evidencias y archivos generados durante las actividades de auditoría, perfilado, autenticación, control de privilegios y conservación de registros en MongoDB 7 Community.

## 1. Documentación de actividades

| Archivo | Descripción |
|---|---|
| `01-edicion-y-limitacion.md` | Edición y limitaciones de MongoDB Community |
| `02-database-profiler.md` | Configuración y uso del Database Profiler |
| `03-bitacora-mongod.md` | Revisión de la bitácora del servidor |
| `04-filtro.md` | Configuración de filtros del perfilador |
| `05-profiler.md` | Operaciones registradas en el perfilador |
| `06-autenticacion.md` | Verificación de autenticación y sus limitaciones |
| `07-privilegios-control-compensatorio.md` | Instantáneas y control de cambios de privilegios |
| `08-conservacion.md` | Exportación y conservación de evidencias |
| `09-comparacion.md` | Comparación entre PostgreSQL y MongoDB |
| `10-respuesta-direccion.md` | Respuesta a las preguntas de Dirección |

## 2. Evidencias complementarias

| Archivo | Descripción |
|---|---|
| `07-privilegios-app-ventas.md` | Privilegios del usuario app_ventas |
| `08-privilegios-soporte.md` | Privilegios del usuario soporte_ana |
| `09-prueba-restriccion-escritura.md` | Prueba de restricción de escritura |
| `10-prueba-permiso-lectura.md` | Prueba de permiso de lectura |
| `11-analisis-bitacora.md` | Análisis de los registros de MongoDB |

## 3. Exportaciones y conservación

| Archivo | Descripción |
|---|---|
| `bitacora-mongod.log` | Registros del contenedor MongoDB |
| `bitacora-mongod-global.json` | Exportación de los registros globales del servidor |
| `system-profile.json` | Exportación anterior de operaciones del profiler |
| `system-profile-final.json` | Exportación final de operaciones del profiler |
| `hashes-conservacion.sha256` | Hashes SHA-256 de las dos exportaciones de conservación |
| `hashes.sha256` | Hashes SHA-256 de los archivos de evidencias, excluyendo este mismo archivo |

## 4. Consideraciones y limitaciones

Se utilizó MongoDB Community Edition 7. Las pruebas se realizaron con los usuarios `app_ventas` y `soporte_ana`, utilizando los roles `readWrite` y `read`, respectivamente.

MongoDB Community no cuenta con la auditoría nativa disponible en Enterprise. Por ello, se utilizaron el Database Profiler, los registros de `mongod` y las instantáneas de privilegios como mecanismos complementarios.

Las pruebas de autenticación fallida y correlación de eventos no quedaron demostradas con los registros disponibles. Estas limitaciones se reconocen en la documentación y en la respuesta a Dirección.

Los archivos de bitácora y perfilado pueden contener datos de prueba. Se recomienda revisar su contenido antes de compartirlos.


Se utilizó MongoDB Community Edition 7. Las pruebas se realizaron con los usuarios `app\_ventas` y `soporte\_ana`, utilizando los roles `readWrite` y `read`, respectivamente.



Los archivos de bitácora y perfilado pueden contener datos de prueba. Se recomienda revisar su contenido antes de compartirlos.

