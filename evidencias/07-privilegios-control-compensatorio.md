\# Actividad 7. Privilegios y control compensatorio



\## Objetivo

Comparar los privilegios de `app\_ventas` antes y después de un cambio administrativo mediante instantáneas.



\## 1. Estado inicial

El usuario `app\_ventas` tenía el rol `readWrite` sobre la base de datos `comercial`.



Se guardó una instantánea en `auditoria.instantaneas\_privilegios`.



\- Etapa: `antes\_del\_cambio`

\- Fecha: 2026-11-17 05:16:39.970 UTC

\- ID: `6afbe33729b85ad858f670a6`



\## 2. Cambio de privilegios

Se agregó temporalmente el rol `dbAdmin` a `app\_ventas` mediante `grantRolesToUser`. La operación respondió `ok: 1`.



Se guardó una segunda instantánea.



\- Etapa: `despues\_del\_cambio`

\- Fecha: 2026-11-17 05:18:12.633 UTC

\- ID: `6afbe39429b85ad858f670a7`



\## 3. Comparación



| Estado |

