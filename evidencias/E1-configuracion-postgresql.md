\# E1. Configuración de PostgreSQL



\## Objetivo



Documentar la configuración vigente de los registros de actividad de PostgreSQL 18.6.



\## Configuración consultada



Se utilizó la vista `pg\_settings` para consultar los parámetros relacionados con el registro de conexiones y modificaciones.



| Parámetro | Valor |

|---|---|

| logging\_collector | on |

| log\_statement | mod |

| log\_connections | all |

| log\_disconnections | on |

| log\_destination | stderr |

| log\_line\_prefix | %m \[%p] %u@%d |

| log\_filename | postgresql-%Y-%m-%d\_%H%M%S.log |



\## Archivo de registro activo



La consulta `SELECT pg\_current\_logfile();` devolvió:



`log/postgresql-2026-11-26\_135747.log`



\## Interpretación



El recolector de registros se encuentra habilitado. La configuración registra conexiones, desconexiones y sentencias de modificación de datos o estructura.



El parámetro `log\_line\_prefix` permite identificar la fecha y hora, el proceso, el usuario y la base de datos asociados a cada registro.



La configuración `log\_statement = mod` no registra todas las consultas de lectura, por lo que no representa una auditoría completa de todas las operaciones realizadas.



\## Resultado



Se comprobó que PostgreSQL mantiene habilitados mecanismos de registro para conexiones y modificaciones. Esta evidencia corresponde a la configuración observada durante la revisión del 26 de noviembre de 2026.

