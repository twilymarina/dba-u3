\# Actividad 9. Comparación de mecanismos de auditoría



\## Objetivo

Comparar las capacidades de auditoría y trazabilidad de PostgreSQL, MongoDB Community y MongoDB Enterprise/Atlas.



\## 1. Tabla comparativa



| Característica | PostgreSQL | MongoDB Community | MongoDB Enterprise / Atlas |

|---|---|---|---|

| Registro de conexiones | Sí, mediante parámetros de logging | Sí, mediante logs del servidor | Sí |

| Registro de consultas | Mediante `log\_statement` y otras opciones | Mediante Database Profiler | Sí, con herramientas adicionales según el producto |

| Registro de operaciones CRUD | Logs, extensiones y triggers | Database Profiler, según su configuración | Auditoría nativa y otras herramientas |

| Auditoría de cambios de privilegios | Puede apoyarse en logs y mecanismos adicionales | No cuenta con auditoría nativa completa | Auditoría nativa según edición y configuración |

| Registro de usuario | Puede identificarse mediante logs y contexto de sesión | Puede aparecer en `system.profile` y eventos de autenticación | Disponible según el mecanismo de auditoría |

| Registro de aplicación | Puede configurarse mediante parámetros de sesión y logs | Puede aparecer como `appName` | Disponible según el mecanismo utilizado |

| Conservación | Archivos de log y tablas de auditoría | Logs del servidor y exportaciones de `system.profile` | Herramientas de auditoría y conservación según configuración |

| Limitaciones | Requiere configurar correctamente logs, permisos y triggers | El perfilador no sustituye una auditoría nativa y puede generar sobrecarga | Depende de la edición, configuración y políticas de retención |



\## 2. Análisis



PostgreSQL permite configurar registros de conexiones, consultas y cambios mediante diferentes parámetros y mecanismos, además de utilizar triggers para registrar modificaciones en tablas específicas.



MongoDB Community ofrece herramientas como Database Profiler y los registros del servidor. Sin embargo, estos mecanismos tienen limitaciones para realizar una auditoría completa, especialmente cuando se necesitan registrar cambios administrativos y de privilegios.



MongoDB Enterprise y los servicios Atlas ofrecen capacidades de auditoría más completas, aunque las funciones disponibles dependen de la edición y del servicio contratado.



\## 3. Conclusión



Los tres entornos permiten obtener información útil para la trazabilidad, pero no ofrecen las mismas capacidades de forma predeterminada.



En MongoDB Community es necesario complementar el perfilador y los logs con controles adicionales, como instantáneas de privilegios, exportación de evidencias y cálculo de hashes.



Para una organización que necesita auditoría detallada, es importante seleccionar el motor y la edición considerando sus requisitos de seguridad, trazabilidad, conservación y presupuesto.

