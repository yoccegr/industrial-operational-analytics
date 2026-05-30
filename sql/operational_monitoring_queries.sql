#Validación de estructura, integridad
SELECT *
  FROM industrial_operational_monitoring.operational_monitoring
  LIMIT 10;

#Severidad contextual de fallas, desviación respecto al baseline
SELECT `condition`,
	   AVG(health_score) AS avg_health_score,
	   MAX(health_score) AS max_health_score,
	   MIN(health_score) AS min_health_score
  FROM industrial_operational_monitoring.operational_monitoring
GROUP BY `condition`;

#Validación de la lógica de clasificación
SELECT
    operational_state,
    COUNT(*) AS total
FROM industrial_operational_monitoring.operational_monitoring
GROUP BY operational_state;