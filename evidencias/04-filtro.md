# Evidencia 04 - Filtro del Database Profiler

## Configuración

Se configuró el Database Profiler en nivel 1 con un filtro para registrar únicamente las operaciones `insert`, `update` y `remove`.

```javascript
db.setProfilingLevel(1, {
  filter: {
    op: { $in: ["insert", "update", "remove"] }
  }
})
```

## Resultados

Se consultaron los registros de `system.profile` para comprobar qué operaciones se estaban almacenando.

- Las operaciones de tipo `update` aparecieron en los registros.
- Las operaciones de consulta (`query`) no se incluyeron en el resultado.
- El filtro permitió limitar la información almacenada a las operaciones de escritura indicadas.

## Interpretación

El filtro permite reducir el volumen de registros del profiler y concentrarse en los cambios realizados sobre los datos. Sin embargo, también limita la información disponible, porque deja fuera las consultas de lectura.

Por esta razón, la configuración debe elegirse de acuerdo con el objetivo de monitoreo y las necesidades de trazabilidad.

