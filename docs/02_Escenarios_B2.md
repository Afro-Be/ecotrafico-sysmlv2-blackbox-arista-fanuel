# Escenarios B2 – EcoTráfico-IoT

Los escenarios se documentan desde la perspectiva de Caja Negra: describen objetivos observables de actores externos y la interacción con el SoI. No se incluyen componentes internos de implementación.

## UC-01 – Consultar condiciones integradas de una intersección
- **Actor principal:** Analista de movilidad/ambiente.
- **Actores secundarios:** Operador del centro de control.
- **Objetivo:** Consultar información ambiental y vehicular integrada para una intersección o zona y un periodo seleccionado.
- **Sujeto (SoI):** EcoTráfico-IoT.
- **Precondiciones:** La plataforma se encuentra disponible; existen registros recibidos para la zona/periodo consultado o se debe informar su ausencia; el actor cuenta con autorización conforme a política pendiente de definición.
- **Disparador:** El analista necesita revisar las condiciones ambientales y vehiculares de una intersección durante un intervalo determinado.
- **Flujo principal:**
  1. El actor solicita la consulta e identifica la intersección/zona y el periodo.
  2. El SoI verifica que los parámetros de consulta sean válidos.
  3. El SoI recupera los registros disponibles para las variables observadas.
  4. El SoI organiza la información por tiempo y ubicación.
  5. El SoI presenta las condiciones ambientales y el flujo vehicular, indicando valores, unidades, marcas temporales y disponibilidad/ausencia de datos.
  6. El actor revisa la información presentada.
- **Flujos alternativos:**
  - **A1.** Si el actor no especifica un periodo, el SoI solicita que lo indique o aplica un periodo predeterminado únicamente si este ha sido acordado y documentado.
  - **A2.** Si existen registros parciales, el SoI presenta los datos disponibles e identifica los intervalos sin información, sin completar valores de manera ficticia.
- **Excepciones:**
  - **E1.** Si la intersección/zona solicitada no pertenece al ámbito configurado, el SoI informa que no hay datos consultables para esa ubicación.
  - **E2.** Si no existen registros para el periodo, el SoI comunica que no hay información disponible.
  - **E3.** Si ocurre un fallo temporal de consulta, el SoI informa que no pudo completar la operación y evita presentar datos como actuales.
- **Postcondiciones:** La información disponible queda presentada para consulta. No se modifica la medición original ni se infieren datos faltantes.
- **Necesidades B1 relacionadas:** NEED-01, NEED-07.
- **Flujos B3 relacionados:** FL-01, FL-03, FL-04.
- **MoE B4 relacionadas:** MOE-02, MOE-04, MOE-05.
- **Supuestos/asuntos por validar:** Autorización de acceso por rol; periodo predeterminado; ámbito/configuración de zonas piloto.
- **Criterios de aceptación:** La consulta identifica zona y periodo; muestra las variables disponibles con referencia temporal, unidad y ubicación; distingue registros ausentes de valores medidos; no presenta información no disponible como si fuera válida.

## UC-02 – Gestionar alerta por superación de umbral ambiental
- **Actor principal:** Operador del centro de control.
- **Actores secundarios:** Ciudadano/conductor, únicamente si la comunicación pública se define como parte del alcance y política de publicación.
- **Objetivo:** Recibir y consultar una alerta local cuando una medición válida supera un umbral ambiental definido.
- **Sujeto (SoI):** EcoTráfico-IoT.
- **Precondiciones:** La plataforma está operativa; recibe mediciones; los umbrales aplicables están configurados y versionados. Umbrales del caso: CO₂ > 1000 ppm, temperatura > 38 °C o ICA > 150.
- **Disparador:** Una medición válida recibida por el SoI supera uno de los umbrales ambientales definidos.
- **Flujo principal:**
  1. El SoI recibe una medición con variable, valor, unidad, instante y referencia espacial.
  2. El SoI verifica que la medición sea utilizable conforme a reglas de validación pendientes de precisar.
  3. El SoI compara el valor con el umbral correspondiente.
  4. Al detectar la superación, el SoI genera una alerta local.
  5. El SoI registra la variable, el valor, el umbral, la ubicación y la marca temporal.
  6. El SoI comunica la alerta al operador por el mecanismo de interacción disponible.
  7. El operador consulta el detalle de la alerta.
- **Flujos alternativos:**
  - **A1.** Si la medición no supera el umbral, no se genera esta alerta y el registro continúa disponible para consulta.
  - **A2.** Si se detectan varias variables sobre sus umbrales, el SoI registra las condiciones correspondientes y evita duplicidades no justificadas.
  - **A3.** Si la conectividad a internet no está disponible, la alerta local se genera sin depender de la conexión externa; los datos pendientes se conservan para sincronización posterior.
- **Excepciones:**
  - **E1.** Si la medición no supera la validación de calidad, no se debe tratar como una superación confirmada; el SoI registra o comunica la condición de dato no válido según reglas por definir.
  - **E2.** Si falla el canal de comunicación con el operador, el SoI conserva el evento y aplica el mecanismo alternativo que se defina; no se asume el mecanismo en Caja Negra.
- **Postcondiciones:** La alerta local queda generada en menos de 500 ms según la condición del caso, y el evento queda registrado con contexto suficiente para su consulta.
- **Necesidades B1 relacionadas:** NEED-02.
- **Flujos B3 relacionados:** FL-01, FL-02.
- **MoE B4 relacionadas:** MOE-01.
- **Supuestos/asuntos por validar:** Reglas de validación de medición; mecanismo alternativo ante falla de canal; política de comunicación pública.
- **Criterios de aceptación:** La alerta corresponde a una medición válida que supera el umbral aplicable; identifica variable, valor, unidad, ubicación y hora; la generación local cumple el límite de menos de 500 ms.
- **Precaución:** Este caso no define la condición crítica compuesta por congestión alta y mala calidad del aire; la definición operacional de “mala calidad del aire” está pendiente de validación.

## UC-03 – Consultar históricos y tendencias
- **Actor principal:** Analista de movilidad/ambiente.
- **Actores secundarios:** Operador del centro de control; Gerencia de Movilidad y Gestión Ambiental (consulta indirecta mediante reportes/indicadores, si se define).
- **Objetivo:** Consultar registros históricos para analizar tendencias y comparar condiciones ambientales y vehiculares entre zonas y periodos.
- **Sujeto (SoI):** EcoTráfico-IoT.
- **Precondiciones:** Existen registros históricos conservados; el actor tiene autorización de acceso; las zonas/periodos consultados están dentro del ámbito definido.
- **Disparador:** El analista requiere comparar el comportamiento de variables en un periodo o detectar tendencias/focos críticos.
- **Flujo principal:**
  1. El actor selecciona zona(s), periodo y variables de interés.
  2. El SoI valida los parámetros de consulta y el alcance autorizado.
  3. El SoI recupera registros históricos disponibles y sus metadatos de tiempo, ubicación y estado de calidad.
  4. El SoI organiza la información para comparación temporal y/o por zona.
  5. El SoI presenta tendencias, valores agregados o series disponibles, indicando vacíos, datos no válidos o no sincronizados.
  6. El actor analiza la información y, si corresponde, selecciona otro periodo/zona para comparar.
- **Flujos alternativos:**
  - **A1.** Si el actor selecciona múltiples zonas, el SoI presenta la comparación con identificación clara de cada zona.
  - **A2.** Si existen datos parciales o intervalos sin información, el SoI los marca explícitamente y no los interpola como hechos.
  - **A3.** Si el actor solicita una variable sin datos en el periodo, el SoI informa la ausencia y mantiene disponibles las demás variables consultadas.
- **Excepciones:**
  - **E1.** Si el periodo solicitado es inválido o fuera del rango disponible, el SoI solicita corrección.
  - **E2.** Si no hay registros históricos para los parámetros solicitados, el SoI informa ausencia de información.
  - **E3.** Si ocurre un fallo temporal de consulta, el SoI no presenta resultados parciales como completos sin indicarlo.
- **Postcondiciones:** El actor obtiene información histórica consultable para análisis; los registros originales no se modifican.
- **Necesidades B1 relacionadas:** NEED-03, NEED-07.
- **Flujos B3 relacionados:** FL-03, FL-04.
- **MoE B4 relacionadas:** MOE-04, MOE-05, MOE-06.
- **Supuestos/asuntos por validar:** Formato de agregación/visualización; definición de “consistente” para históricos; política de retención histórica; criterios de comparación entre zonas.
- **Criterios de aceptación:** La consulta permite seleccionar zona y periodo; presenta marcas temporales y ubicación; diferencia datos válidos, ausentes o no válidos; permite comparar periodos/zonas sin alterar datos originales.

## UC-04 – Consultar información pública de condiciones ambientales y de tránsito
- **Actor principal:** Ciudadano/conductor.
- **Actores secundarios:** Gerencia/autoridad competente (define política de publicación; externo al flujo directo).
- **Objetivo:** Consultar información pública, comprensible y pertinente sobre condiciones ambientales y de tránsito en el entorno vial.
- **Sujeto (SoI):** EcoTráfico-IoT.
- **Precondiciones:** Existe información aprobada para publicación pública; la política de acceso/publicación está definida o, mientras esté pendiente, el alcance público se limita a lo autorizado.
- **Disparador:** El ciudadano/conductor desea conocer las condiciones ambientales o de tránsito de una zona antes o durante su desplazamiento.
- **Flujo principal:**
  1. El actor solicita información pública para una zona o intersección permitida.
  2. El SoI verifica que la solicitud corresponda a información de publicación autorizada.
  3. El SoI recupera la información pública disponible, con marca temporal y nivel de agregación definido.
  4. El SoI presenta la información de forma comprensible, indicando vigencia y zona.
  5. El actor consulta la información presentada.
- **Flujos alternativos:**
  - **A1.** Si existe una alerta pública autorizada para la zona, el SoI la presenta junto con la condición observada.
  - **A2.** Si la información disponible está desactualizada o incompleta, el SoI indica la vigencia/limitación de los datos.
- **Excepciones:**
  - **E1.** Si la zona solicitada no tiene información pública autorizada, el SoI informa que no hay información pública disponible para esa zona.
  - **E2.** Si no se puede completar la consulta, el SoI evita mostrar datos privados o no autorizados.
- **Postcondiciones:** El actor recibe únicamente información pública autorizada y comprensible; no se exponen datos restringidos.
- **Necesidades B1 relacionadas:** NEED-04.
- **Flujos B3 relacionados:** FL-05.
- **MoE B4 relacionadas:** MOE-05.
- **Supuestos/asuntos por validar:** Política de publicación, nivel de agregación, latencia aceptable, zonas públicas, tratamiento de privacidad y autorización de alertas públicas.
- **Criterios de aceptación:** La información presentada es comprensible e identifica zona y vigencia; no incluye datos no autorizados; distingue información disponible de no disponible.

## UC-05 – Gestionar continuidad y sincronización ante pérdida/restablecimiento de conectividad
- **Actor principal:** Personal técnico de operación y mantenimiento.
- **Actores secundarios:** Infraestructura/servicio de conectividad (entidad externa).
- **Objetivo:** Verificar que la información generada durante una pérdida de conectividad se conserve temporalmente y se sincronice al restablecerse la conexión.
- **Sujeto (SoI):** EcoTráfico-IoT.
- **Precondiciones:** El SoI está operativo en su ámbito de primera fase; existe una política/definición pendiente sobre la unidad de “50 lecturas”; el personal técnico tiene autorización para consultar estado operativo.
- **Disparador:** Se detecta una pérdida de conectividad o el restablecimiento posterior del servicio de conectividad.
- **Flujo principal:**
  1. El SoI detecta la interrupción de conectividad con la infraestructura externa.
  2. El SoI conserva localmente los registros generados durante la interrupción, dentro del límite mínimo establecido por el caso.
  3. El SoI mantiene disponible el estado de continuidad para consulta del personal técnico.
  4. Al restablecerse la conectividad, el SoI inicia la sincronización de los registros pendientes.
  5. El SoI proporciona evidencia del resultado de sincronización: registros pendientes, sincronizados o con falla.
  6. El personal técnico consulta el estado y confirma si la continuidad fue preservada.
- **Flujos alternativos:**
  - **A1.** Si la conectividad se restablece antes de alcanzar el límite de conservación, el SoI sincroniza todos los registros pendientes disponibles.
  - **A2.** Si la interrupción supera la capacidad mínima definida, el SoI registra la condición de límite alcanzado y la pone en estado consultable, sin descartar silenciosamente información.
- **Excepciones:**
  - **E1.** Si falla la sincronización tras restablecer conectividad, el SoI conserva los registros pendientes cuando sea posible y reporta el fallo.
  - **E2.** Si no hay evidencia de sincronización, el SoI marca el estado como pendiente/no confirmado.
- **Postcondiciones:** Los registros conservados quedan identificados con su estado de sincronización; el personal técnico conoce si hubo pérdida, conservación, sincronización o falla.
- **Necesidades B1 relacionadas:** NEED-05, NEED-08.
- **Flujos B3 relacionados:** FL-06, FL-07, FL-08.
- **MoE B4 relacionadas:** MOE-03, MOE-06.
- **Supuestos/asuntos por validar:** Significado exacto de “al menos 50 lecturas”; criterio de confirmación de sincronización; manejo de duplicados; ventana máxima de desconexión soportada.
- **Criterios de aceptación:** Ante desconexión, el SoI conserva al menos el mínimo de lecturas definido por el caso; al restablecer conectividad, intenta sincronizar; el estado de registros pendientes/sincronizados/fallidos es consultable.

## UC-06 – Revisar calidad y estado de la información
- **Actor principal:** Administrador autorizado.
- **Actores secundarios:** Personal técnico de operación y mantenimiento; Analista de movilidad/ambiente.
- **Objetivo:** Revisar el estado y calidad de la información disponible para identificar registros válidos, incompletos, inválidos, atrasados o no sincronizados.
- **Sujeto (SoI):** EcoTráfico-IoT.
- **Precondiciones:** Existen registros o metadatos de estado disponibles; el actor cuenta con autorización; las reglas de calidad están definidas o marcadas como pendientes.
- **Disparador:** El administrador necesita verificar la confiabilidad de la información antes de su uso operativo o de análisis.
- **Flujo principal:**
  1. El actor solicita la revisión de calidad/estado por zona, periodo o tipo de condición.
  2. El SoI recupera registros y metadatos asociados: marca temporal, ubicación, estado de validación, completitud y estado de sincronización.
  3. El SoI clasifica la información según reglas de calidad aplicables o indica cuando una regla está pendiente de definición.
  4. El SoI presenta el resultado, diferenciando datos válidos, incompletos, inválidos, atrasados o pendientes de sincronización.
  5. El actor revisa el resultado y determina si la información es apta para consulta, análisis o requiere atención operativa.
- **Flujos alternativos:**
  - **A1.** Si no se han definido reglas específicas para una condición, el SoI presenta el estado observable y marca la regla como pendiente de validación.
  - **A2.** Si se detectan datos no sincronizados, el SoI los separa de los datos confirmados como disponibles en la consulta remota.
- **Excepciones:**
  - **E1.** Si no hay metadatos suficientes para clasificar un registro, el SoI lo marca como estado indeterminado y no lo presenta como válido.
  - **E2.** Si la consulta de estado falla, el SoI informa la imposibilidad de completar la revisión.
- **Postcondiciones:** El actor cuenta con una vista del estado/calidad de la información; los registros no se alteran sin una regla o acción autorizada definida.
- **Necesidades B1 relacionadas:** NEED-06, NEED-08.
- **Flujos B3 relacionados:** FL-03, FL-07.
- **MoE B4 relacionadas:** MOE-04, MOE-06.
- **Supuestos/asuntos por validar:** Reglas de validación, umbrales de atraso, definición de dato incompleto/inválido, permisos de administración y acciones correctivas autorizadas.
- **Criterios de aceptación:** El SoI distingue datos válidos de no válidos/incompletos/atrasados/pendientes cuando existe evidencia; no clasifica como válido un registro con estado indeterminado; presenta metadatos mínimos de tiempo y ubicación cuando están disponibles.