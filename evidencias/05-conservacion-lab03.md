\# Actividad 5. Conservación de registros



\## Objetivo



Documentar los periodos de conservación propuestos para los registros de PostgreSQL y MongoDB, considerando su utilidad para auditoría, los riesgos de pérdida y la protección de datos personales.



\## 1. Criterios de conservación



Los periodos establecidos son criterios internos propuestos para este laboratorio y no representan plazos legales.



| Tipo de registro | Periodo propuesto | Responsable |

|---|---|---|

| Accesos de PostgreSQL | 90 días | DBA |

| Cambios de privilegios y estructura | 1 año | DBA |

| Modificaciones de datos | 90 días | DBA |

| Auditoría de cambios de clientes | 1 año, una vez implementada | DBA y auditoría interna |

| Bitácora de mongod | 90 días | Administrador de MongoDB |

| system.profile | Máximo 7 días | Administrador de MongoDB |

| Instantáneas de privilegios de MongoDB | 1 año | Administrador de MongoDB |



Los criterios completos, las justificaciones y las acciones al vencer cada periodo se encuentran en `evidencias/05-conservacion.md`.



\## 2. Estado de los registros en el entorno



Durante la revisión se comprobó lo siguiente:



\- PostgreSQL tiene habilitado `logging\_collector` y genera archivos de registro.

\- La configuración `log\_statement` tiene el valor `mod`, por lo que registra sentencias de modificación.

\- Existe la colección `comercial.system.profile` en MongoDB.

\- Existe la colección `auditoria.instantaneas\_privilegios`, con registros de privilegios anteriores y posteriores a un cambio.

\- Se cuenta con exportaciones previas de la bitácora de MongoDB y del perfilador.

\- No se encontró una tabla `auditoria.cambios\_clientes` en PostgreSQL.



La ausencia de una tabla de auditoría de clientes representa un área de mejora. El periodo propuesto para ese registro solo podrá aplicarse cuando el mecanismo sea implementado.



\## 3. Evidencias de integridad



En actividades anteriores se generaron exportaciones y huellas SHA-256 para archivos de MongoDB.



Entre los archivos existentes se encuentran:



\- `evidencias/system-profile-final.json`

\- `evidencias/bitacora-mongod-global.json`

\- `evidencias/hashes-conservacion.sha256`



Las huellas permiten comprobar si los archivos exportados fueron modificados después de calcularlas. No demuestran por sí solas el origen ni la fecha de generación.



\## 4. Protección de datos personales



Los registros pueden contener datos personales o información sobre privilegios de usuarios. Por ello, su acceso debe limitarse al personal autorizado.



Antes de eliminar registros vencidos se deberá comprobar que no exista una investigación pendiente. Cuando exista un incidente abierto, la eliminación deberá suspenderse hasta contar con la autorización correspondiente.



En los expedientes de auditoría se evitará exponer datos personales completos cuando sea suficiente utilizar identificadores o información resumida.



\## 5. Diferencia entre bitácoras y respaldos



Las bitácoras permiten revisar eventos y operaciones realizadas en los sistemas. Los respaldos permiten recuperar datos y objetos ante una falla o pérdida.



Ambos controles son necesarios y no se sustituyen entre sí.



\## 6. Limitaciones identificadas



\- La colección `system.profile` tiene capacidad limitada y no constituye un historial completo.

\- La información obtenida mediante `getLog` puede perderse al reiniciar el proceso si no se exporta.

\- No existe una tabla específica para auditar cambios de clientes en PostgreSQL.

\- Los periodos establecidos son propuestas internas y requieren revisión periódica.



\## Conclusión



Se documentaron periodos de conservación para los registros de ambos motores de bases de datos. También se identificaron limitaciones relacionadas con la disponibilidad de históricos y la auditoría de modificaciones de clientes.



La conservación deberá acompañarse de controles de acceso, verificación de integridad y autorización antes de eliminar registros.

