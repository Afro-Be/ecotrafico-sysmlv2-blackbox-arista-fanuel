# EcoTráfico-IoT – Starter Kit de Caja Negra (MagicGrid / SysML v2)

Este repositorio es un punto de partida para la Práctica 3. Reutiliza el entorno de VS Code + Syside configurado en el Laboratorio 2.

## Alcance
Se trabaja exclusivamente la capa Problema / Caja Negra de MagicGrid:
- B1: necesidades de interesados.
- B2: casos de uso y escenarios.
- B3: contexto del SoI y flujos externos.
- B4: medidas de efectividad (MoE).

El SoI se mantiene como una unidad. No se modelan todavía sensores, ESP32, gateway, MQTT, base de datos, backend ni dashboard como arquitectura interna.

## Estructura
- `docs/01_Caso_y_alcance.md`: descripción, ficha del SoI y alcance.
- `docs/02_Escenarios_B2.md`: escenarios de casos de uso.
- `model/sysml/EcoTrafico_CajaNegra.sysml`: modelo textual inicial SysML v2.
- `data/`: catálogos CSV y matriz de trazabilidad.
- `evidence/`: diagramas y capturas de validación.

## Trabajo del estudiante
1. Revisar y completar los CSV, distinguiendo hechos, inferencias y asuntos por validar.
2. Revisar las definiciones de casos de uso del archivo `.sysml` y mantener consistencia con el catálogo.
3. Completar escenarios UC-03 a UC-06 (UC-07 es opcional y debe justificarse).
4. Validar sintaxis con la versión de Syside instalada. La cobertura de diagramas y ciertas construcciones puede variar según versión.
5. Guardar evidencias reales y realizar commit.

## Advertencias del caso
- La condición “mala calidad del aire” que combinada con congestión alta define condición crítica no tiene umbral operacional especificado.
- “Al menos 50 lecturas” durante pérdida de internet requiere precisar si se refiere a lecturas por variable, por nodo o registros completos.
- El área exacta del piloto y la política de datos públicos/privados están pendientes.
- La IA predictiva a 30 minutos es una fase futura, no una función comprometida en la primera fase.

## Validación
No asumir que el archivo compila solo por su apariencia. Abrirlo con Syside, revisar diagnósticos y ajustar únicamente según la especificación SysML v2 y la versión de la herramienta.
