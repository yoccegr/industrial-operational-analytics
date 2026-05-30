# Operational Health Scoring para Monitoreo de Procesos Industriales

🌎 Idioma:

- 🇺🇸 [English Version](README.md)
- 🇨🇱 Español (actual)

---

## Descripción General

Los entornos industriales generan continuamente grandes volúmenes de datos provenientes de sistemas de control, historians, sensores, PLCs, plataformas DCS, SCADA y aplicaciones de monitoreo.

A pesar de la disponibilidad de esta información, gran parte de las estrategias de supervisión continúan dependiendo de thresholds estáticos y límites de alarma fijos, dificultando la detección temprana de degradaciones operacionales en procesos dinámicos.

Este proyecto explora un enfoque de monitoreo contextual basado en el comportamiento operacional del proceso en lugar de depender exclusivamente de límites fijos.

La idea central consiste en construir un Operational Health Score (OHS) capaz de cuantificar qué tan alejado se encuentra el comportamiento actual respecto a una condición operacional esperada, permitiendo detectar desviaciones tempranas y reduciendo la dependencia de thresholds estáticos.

El framework fue validado utilizando el Tennessee Eastman Process (TEP), uno de los benchmarks más utilizados en investigación de monitoreo y detección de fallas industriales.

---

## Objetivos del Proyecto

- Monitoreo operacional contextual
- Analítica multivariable de procesos
- Detección temprana de desviaciones operacionales
- Reducción de falsas alarmas
- Scoring operacional continuo
- Visualización y soporte a la toma de decisiones
- Base para futuras aplicaciones predictivas

---

## Enfoque General

```text
Fuentes de Datos Industriales
(CSV / Historian / OPC-UA / SCADA)
                ↓
Análisis Exploratorio
                ↓
Construcción de Baseline
                ↓
Operational Health Scoring
                ↓
Clasificación Operacional
                ↓
Monitoreo Temporal
                ↓
Visualización y Soporte Operacional
```

En lugar de depender únicamente de límites fijos, el framework evalúa el comportamiento operacional respecto a una condición esperada de referencia.

---

## Entorno de Validación

Se utilizó el Tennessee Eastman Process (TEP) como entorno de validación.

TEP es ampliamente utilizado para:

- Monitoreo de procesos
- Detección de fallas
- Diagnóstico de fallas
- Analítica multivariable
- Validación de estrategias de control

Datasets utilizados:

- TEP_FaultFree_Training.csv
- TEP_FaultFree_Testing.csv
- TEP_Faulty_Training.csv
- TEP_Faulty_Testing.csv

Condiciones analizadas:

- Operación normal
- Fault 1
- Fault 4
- Fault 7

---

## Operational Health Score (OHS)

```text
OHS = mean( abs((x - μ) / σ) )
```

Donde:

- x = valor actual de la variable
- μ = media del baseline
- σ = desviación estándar del baseline

Beneficios:

- Interpretación contextual del comportamiento operacional
- Menor dependencia de thresholds estáticos
- Representación continua de severidad operacional
- Agregación multivariable en un único indicador

---

## Dashboard y Capa Operacional

El dashboard desarrollado en Power BI incorpora:

- KPIs operacionales
- Monitoreo temporal
- Seguimiento del Operational Health Score
- Comparación entre condiciones operacionales
- Visualización ejecutiva para monitoreo

---

## Arquitectura Conceptual

```text
Fuente de Datos Industrial
(CSV / Historian / OPC-UA / SCADA)
                ↓
Capa Analítica en Python
                ↓
Operational Health Scoring
                ↓
Capa Operacional SQL
                ↓
Visualización y Monitoreo
(Power BI / Grafana / Plataformas BI)
```

---

## Stack Tecnológico

- Python
- Pandas
- NumPy
- Scikit-learn
- Matplotlib
- Seaborn
- SQL
- MySQL
- Power BI
- Jupyter Notebook
- VS Code

---

## Estructura del Proyecto

```text
01_operational_exploration.ipynb
02_baseline_operational_analysis.ipynb
03_operational_generalization.ipynb
04_multifault_operational_analysis.ipynb
05_operational_scoring.ipynb
06_operational_dashboard_dataset.ipynb
07_model_validation_auc_f1.ipynb
```

---

## Resultados de Validación

| Métrica | Resultado |
|----------|----------|
| ROC-AUC | 0.787 |
| Precision | 0.993 |
| Recall | 0.505 |
| F1-Score | 0.669 |

---

## Hallazgos Clave

- Los procesos industriales presentan variabilidad incluso en condiciones normales.
- Los thresholds estáticos pueden generar falsas alarmas.
- Las condiciones fault modifican el comportamiento operacional de forma medible.
- El monitoreo contextual mejora la interpretación del proceso.
- El scoring basado en baseline aporta contexto operacional significativo.
- Se obtuvo una alta precisión con una tasa muy baja de falsas alarmas.

---

## Aplicaciones Potenciales

- Monitoreo de procesos industriales
- Plantas químicas
- Operaciones mineras
- Sistemas de manufactura
- Utilities y tratamiento de agua
- Sistemas energéticos
- Refrigeración industrial
- Mantenimiento predictivo
- Gestión avanzada de alarmas

---

## Roadmap Futuro

- Clasificación dinámica de estados operacionales
- Lógica adaptativa de alarmas
- Analítica en tiempo real
- Detección multivariable de anomalías
- Modelos de mantenimiento predictivo
- Clasificación automática de fallas
- Integración con historians
- Conectividad OPC-UA
- Integración MQTT
- Generación automática de alertas
- Analítica operacional explicable
- Despliegue en entornos DCS y SCADA

---

## Conclusión

Este proyecto demuestra que las estrategias de monitoreo operacional contextual pueden complementar significativamente los enfoques tradicionales basados en thresholds estáticos.

Más que reemplazar sistemas existentes, la propuesta busca incorporar una capa analítica adicional capaz de extraer información operacional más rica a partir de datos industriales ya disponibles.

La visión de largo plazo es evolucionar esta prueba de concepto hacia un framework de analítica operacional independiente del fabricante, capaz de integrarse con múltiples plataformas industriales mediante estándares abiertos y arquitecturas modernas de datos.