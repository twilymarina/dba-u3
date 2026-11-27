\# E2. Privilegios de PostgreSQL



\## Objetivo



Documentar los atributos de los roles y sus privilegios directos sobre las tablas de los esquemas `public` y `gobierno`.



\## Resultado de la consulta



Se consultaron los roles `postgres`, `app\_ventas` y `soporte\_ana`, mediante `pg\_roles` e `information\_schema.role\_table\_grants`.



| Usuario | Superusuario | Crear bases | Crear roles | Privilegios |

|---|---|---|---|---|

| app\_ventas | No | No | No | SELECT, UPDATE sobre public.clientes |

| postgres | Sí | Sí | Sí | Privilegios administrativos sobre public.clientes y gobierno.solicitudes\_cambio |

| soporte\_ana | No | No | No | SELECT sobre public.clientes |



\## Revisión de solicitudes de cambio



Se comprobó que `app\_ventas` y `soporte\_ana` no tienen privilegios directos registrados sobre `gobierno.solicitudes\_cambio`.



\## Interpretación



Los permisos de las cuentas operativas se encuentran limitados en comparación con los del administrador.



`app\_ventas` puede consultar y actualizar información de clientes, mientras que `soporte\_ana` únicamente puede consultarla. La administración de solicitudes de cambio permanece fuera de los privilegios directos de ambas cuentas.



\## Limitación



La consulta documenta privilegios directos sobre tablas. No representa por sí sola todos los permisos efectivos que podrían heredarse mediante membresías de roles, permisos de esquema u otros mecanismos.



\## Resultado



Se identificó una separación de permisos entre administración, ventas y soporte en PostgreSQL 18.6. La evidencia corresponde a la consulta realizada el 26 de noviembre de 2026.

