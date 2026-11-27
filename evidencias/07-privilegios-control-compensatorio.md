# Actividad 7. Privilegios y control compensatorio

## Objetivo

Comparar los privilegios de `app_ventas` antes y después de un cambio administrativo mediante instantáneas y verificar su estado actual.

## 1. Estado inicial

El usuario `app_ventas` tenía el rol `readWrite` sobre la base de datos `comercial`.

Se guardó una instantánea en `auditoria.instantaneas_privilegios`.

- Etapa: `antes_del_cambio`
- Fecha: 2026-11-17 05:16:39.970 UTC
- ID: `6afbe33729b85ad858f670a6`

## 2. Cambio de privilegios

Se agregó temporalmente el rol `dbAdmin` a `app_ventas` mediante `grantRolesToUser`. La operación respondió `ok: 1`.

Se guardó una segunda instantánea.

- Etapa: `despues_del_cambio`
- Fecha: 2026-11-17 05:18:12.633 UTC
- ID: `6afbe39429b85ad858f670a7`

## 3. Comparación de instantáneas

| Estado | Roles encontrados |
|---|---|
| Antes del cambio | `readWrite` |
| Después del cambio | `readWrite`, `dbAdmin` |
| Estado actual verificado | `readWrite` |

La comparación muestra que existió una ampliación temporal de privilegios administrativos. En la consulta actual realizada con `db.getUser("app_ventas")` ya no aparece el rol `dbAdmin`.

No se dispone en esta evidencia de un registro independiente de la operación que retiró el rol. Por ello, se confirma el estado actual, pero no se atribuye una fecha o responsable a la revocación.

## 4. Revisión de permisos actuales en MongoDB

Se consultó también la cuenta `soporte_ana`.

| Usuario | Roles actuales |
|---|---|
| `app_ventas` | `readWrite` sobre `comercial` |
| `soporte_ana` | `read` sobre `comercial` |

La cuenta de soporte conserva permisos de solo lectura, mientras que la cuenta de ventas tiene permisos de lectura y escritura.

## 5. Revisión de permisos actuales en PostgreSQL

Se consultaron los atributos de los roles y los privilegios sobre `public.clientes`.

| Usuario | Privilegios sobre `public.clientes` |
|---|---|
| `app_ventas` | `SELECT`, `UPDATE` |
| `soporte_ana` | `SELECT` |

También se consultó la tabla `gobierno.solicitudes_cambio`. La consulta no devolvió privilegios directos para `app_ventas` ni `soporte_ana`.

El rol `postgres` conserva atributos de superusuario, creación de bases de datos y creación de roles.

## 6. Hallazgos

- Se identificó una ampliación temporal de privilegios para `app_ventas` en MongoDB.
- El estado actual consultado ya no muestra el rol `dbAdmin`.
- `soporte_ana` conserva permisos de solo lectura en ambos motores.
- En PostgreSQL, `app_ventas` tiene permisos `SELECT` y `UPDATE` sobre clientes.
- Las cuentas operativas no tienen privilegios directos sobre la tabla de solicitudes de cambio.

## 7. Conclusión

Las instantáneas permitieron identificar una ampliación temporal de privilegios y compararla con el estado actual de la cuenta. Las consultas posteriores confirmaron que `dbAdmin` ya no está asignado a `app_ventas`.

Los permisos actuales de ventas y soporte en PostgreSQL y MongoDB muestran una separación de funciones. Sin embargo, se recomienda conservar evidencia independiente de las operaciones de concesión y revocación de privilegios para completar la trazabilidad administrativa.
