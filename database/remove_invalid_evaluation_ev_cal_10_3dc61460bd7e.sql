-- Elimina la evaluación identificada como errónea de Maquinarias.
-- No elimina tablas, estructura, usuarios ni accesos.
-- Revisar el resultado del SELECT antes de ejecutar los DELETE.

USE factoriq;
START TRANSACTION;

SET @codigo = 'EV_CAL_10_3DC61460BD7E';
SET @proyecto_id = (
  SELECT p.id
  FROM proyectos p
  INNER JOIN clientes c ON c.id = p.cliente_id
  WHERE c.slug = 'maquinarias'
  ORDER BY p.id
  LIMIT 1
);

SELECT id, codigo, tipo_evaluacion, proyecto_id
FROM evaluaciones
WHERE codigo = @codigo AND proyecto_id = @proyecto_id;

DELETE ep
FROM evaluacion_preguntas ep
INNER JOIN evaluaciones e ON e.id = ep.evaluacion_id
WHERE e.codigo = @codigo AND e.proyecto_id = @proyecto_id;

DELETE ei
FROM evaluacion_indicadores ei
INNER JOIN evaluaciones e ON e.id = ei.evaluacion_id
WHERE e.codigo = @codigo AND e.proyecto_id = @proyecto_id;

DELETE FROM evaluaciones
WHERE codigo = @codigo AND proyecto_id = @proyecto_id;

COMMIT;
