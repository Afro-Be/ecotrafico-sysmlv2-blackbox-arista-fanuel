# EcoTráfico-IoT: caso y alcance

## 1. Descripción narrativa del problema
En las principales arterias viales de Lima Metropolitana, el crecimiento del parque automotor ha incrementado la presión sobre la movilidad urbana. Durante las horas de mayor circulación se forman congestiones en intersecciones y corredores viales. Los vehículos detenidos o desplazándose lentamente contribuyen a las emisiones y, en determinadas condiciones, coinciden con episodios de deterioro de la calidad del aire y aumento de la temperatura local. Peatones, conductores, vecinos y personas que realizan actividades cerca de las vías quedan expuestos a estas condiciones.

La Gerencia de Movilidad y Gestión Ambiental necesita comprender mejor la relación entre el comportamiento del tránsito y las condiciones ambientales. Sin embargo, la información disponible se encuentra fragmentada: las mediciones ambientales existentes no necesariamente se encuentran asociadas temporal y espacialmente con el flujo vehicular de cada intersección. Los reportes pueden proceder de distintas fuentes, tener diferentes frecuencias o presentar periodos sin información. Esta situación dificulta reconocer focos críticos, comparar zonas y comunicar oportunamente las condiciones que requieren atención.

Por ello, la Gerencia solicita a un equipo de Ingeniería de Sistemas una Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano. La plataforma deberá ofrecer información integrada de las variables observadas, identificar condiciones que superen determinados umbrales, emitir alertas y conservar datos históricos. La solución debe ser distribuida, autónoma y de bajo costo, y debe prepararse para incorporar en una etapa posterior capacidades de analítica predictiva.

## 2. Variables de primera fase
| Variable de primera fase | Significado operacional | Unidad / representación |
|---|---|---|
| Temperatura ambiente | Reconocer condiciones térmicas elevadas y estudiar condiciones locales. | °C |
| Humedad relativa | Aportar contexto para interpretar condiciones ambientales. | % |
| Calidad del aire | Representar la condición del aire mediante ICA y/o material particulado, según definición pendiente. | Índice ICA y/o concentración de partículas |
| Concentración de CO₂ | Observar concentración de dióxido de carbono en el entorno de medición. | ppm |
| Flujo vehicular | Cantidad de vehículos que atraviesa el punto de observación en un intervalo. | vehículos/minuto |

## 3. Condiciones conocidas del caso
| Condición conocida | Dato del caso | Aspecto que debe analizarse / estado |
|---|---|---|
| Actualización | Las cinco variables se actualizan cada 5 segundos. | Distinguir frecuencia de actualización de necesidad del interesado. |
| Alertas locales | CO₂ > 1000 ppm, temperatura > 38 °C o ICA > 150; alerta local en menos de 500 ms. | Identificar actores, escenarios y resultado esperado. |
| Congestión | Más de 25 vehículos/minuto = congestión alta; crítica si coincide con mala calidad del aire. | La regla operacional de mala calidad del aire debe precisarse. |
| Energía | Operación exterior, energía solar y baterías; consumo máximo 1.5 W. | Reconocerlo como restricción del sistema/solución, no como necesidad en sí misma. |
| Conectividad | Conservar localmente al menos las últimas 50 lecturas y sincronizar al restablecer internet. | Debe aclararse si son 50 lecturas por variable, nodo o registros completos. |
| Visualización | Información para ciudadanos/conductores y analistas del centro de control. | Definir qué información es pública y cuál requiere autorización. |
| Evolución futura | IA para predecir picos de contaminación 30 minutos antes y recomendar desvíos. | No tratar la predicción como capacidad disponible en la primera fase. |

## 4. Restricciones del sistema
De acuerdo con el contexto operacional del caso, el Sistema de Interés (SoI) está sujeto a las siguientes restricciones de diseño y operación (que no constituyen necesidades de los interesados ni decisiones de arquitectura interna):
- **Entorno de operación:** Despliegue en exteriores expuestos a condiciones ambientales urbanas.
- **Alimentación energética:** Operación autónoma mediante energía solar y baterías.
- **Presupuesto de potencia:** Consumo energético máximo de **1.5 W** por punto de monitoreo.
- **Arquitectura general:** Solución distribuida, autónoma y de bajo costo.

## 5. Ficha del Sistema de Interés (SoI)
| Ficha SoI | Contenido |
|---|---|
| Nombre del SoI | Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT) |
| Propósito | Integrar y presentar información ambiental y vehicular contextualizada por zona y periodo, identificar condiciones que requieren atención, emitir alertas locales oportunas y conservar información histórica para apoyar la supervisión y gestión urbana. |
| Beneficiarios principales | Gerencia de Movilidad y Gestión Ambiental; operadores del centro de control; analistas de movilidad/ambiente; ciudadanos/conductores; personal técnico de operación y mantenimiento; administradores autorizados. |
| Incluye en primera fase | Monitoreo de cinco variables (temperatura, humedad, calidad del aire, CO₂ y flujo vehicular), validación local, emisión de alertas locales (< 500 ms), conservación temporal (mín. 50 lecturas) y sincronización ante cortes de conectividad, y consulta de información e históricos. |
| Se reserva para fase futura | Analítica predictiva mediante IA para anticipar picos de contaminación con horizonte de 30 minutos y recomendar desvíos preventivos. |
| Exclusiones | **De arquitectura interna (Caja Blanca):** diseño interno de sensores, ESP32, gateway, broker MQTT, base de datos, backend, microservicios, dashboard específico y selección de hardware. **De alcance operacional:** control automático o modificación de tiempos de semáforos *(Supuesto)*; ejecución directa de operativos policiales, desvíos físicos o acciones de emergencia ante alertas por parte de autoridades *(Supuesto)*; implementación de algoritmos de predicción con IA en la primera fase. |
| Supuestos y asuntos por validar | Ver sección 6. |

## 6. Supuestos, ambigüedades y asuntos por validar
1. **Delimitación geográfica del piloto:** el caso no especifica intersecciones o zonas concretas de Lima Metropolitana. No se inventan ubicaciones; se requiere criterio de selección con la Gerencia.
2. **Definición operacional de “mala calidad del aire”:** la condición crítica combina congestión alta (> 25 vehículos/minuto) con mala calidad del aire, pero el umbral/criterio ambiental no está definido.
3. **Unidad de “50 lecturas”:** no se especifica si son 50 lecturas por variable, por nodo o 50 registros multivariable completos. Se registra como pendiente de validación.
4. **Política de datos públicos/privados:** no se define qué información puede ver ciudadanía/conductores, nivel de agregación, latencia aceptable ni controles de acceso.
5. **Reglas de validación de mediciones:** el caso exige considerar mediciones válidas para alertas, pero no define reglas de rango, completitud, marca temporal o tratamiento de datos inválidos.
6. **Mecanismo de sincronización:** se requiere conservar y sincronizar tras recuperar conectividad, pero no se especifica evidencia de confirmación, orden, resolución de duplicados ni ventana máxima.
7. **Línea base y metas de MoE no explícitas:** cobertura de información válida, utilidad para la gestión y preparación para analítica futura carecen de línea base/meta en el caso; deben establecerse con medición y validación posterior.