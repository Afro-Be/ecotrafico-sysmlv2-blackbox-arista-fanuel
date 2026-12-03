package EcoTrafico_CajaNegra {

    doc /* Modelo de Caja Negra (B1-B4) para EcoTráfico-IoT.
           El SoI se representa como una unidad; no se modela arquitectura interna.
           Los escenarios detallados están en docs/02_Escenarios_B2.md y la trazabilidad en data/05_trazabilidad_B1_B4.csv. */

    // Sistema de Interés (SoI)
    part def PlataformaEcoTrafico;

    // Actores y entidades externas (B1/B2/B3)
    part def GerenciaMovilidadAmbiente;
    part def OperadorCentroControl;
    part def AnalistaMovilidadAmbiente;
    part def CiudadanoConductor;
    part def PersonalOperacionMantenimiento;
    part def AdministradorAutorizado;
    part def InfraestructuraConectividad;
    part def EntornoVialAtmosferico;
    part def ServicioAnaliticaFutura;
    part def AutoridadesTransitoFiscalizacion;
    part def ProveedorConectividad;

    // B2 - Casos de uso. Los escenarios detallados están en docs/02_Escenarios_B2.md.
    use case def <'UC-01'> UC01_ConsultarCondicionesIntegradas {
        subject sistema : PlataformaEcoTrafico;
        actor analista : AnalistaMovilidadAmbiente;
        actor operador : OperadorCentroControl;
        objective {
            doc /* Consultar condiciones ambientales y de flujo vehicular integradas
                   para una intersección o zona y un periodo seleccionado. */
        }
    }

    use case def <'UC-02'> UC02_GestionarAlertaUmbralAmbiental {
        subject sistema : PlataformaEcoTrafico;
        actor operador : OperadorCentroControl;
        actor ciudadano : CiudadanoConductor;
        objective {
            doc /* Recibir y consultar una alerta local cuando una medición válida
                   supera un umbral ambiental definido en el caso. */
        }
    }

    use case def <'UC-03'> UC03_ConsultarHistoricosTendencias {
        subject sistema : PlataformaEcoTrafico;
        actor analista : AnalistaMovilidadAmbiente;
        actor operador : OperadorCentroControl;
        actor gerencia : GerenciaMovilidadAmbiente;
        objective {
            doc /* Consultar registros históricos para analizar tendencias y comparar
                   condiciones ambientales y vehiculares entre zonas y periodos. */
        }
    }

    use case def <'UC-04'> UC04_ConsultarInformacionPublica {
        subject sistema : PlataformaEcoTrafico;
        actor ciudadano : CiudadanoConductor;
        objective {
            doc /* Consultar información pública, comprensible y pertinente sobre
                   condiciones ambientales y de tránsito en el entorno vial. */
        }
    }

    use case def <'UC-05'> UC05_GestionarContinuidadSincronizacion {
        subject sistema : PlataformaEcoTrafico;
        actor tecnico : PersonalOperacionMantenimiento;
        actor conectividad : InfraestructuraConectividad;
        objective {
            doc /* Verificar la conservación temporal de información ante pérdida de
                   conectividad y su sincronización al restablecer el servicio. */
        }
    }

    use case def <'UC-06'> UC06_RevisarCalidadEstadoInformacion {
        subject sistema : PlataformaEcoTrafico;
        actor administrador : AdministradorAutorizado;
        objective {
            doc /* Revisar el estado y calidad de la información para identificar
                   registros válidos, incompletos, inválidos, atrasados o no sincronizados. */
        }
    }

    use case def <'UC-07'> UC07_ConsultarIndicadoresGestion {
        subject sistema : PlataformaEcoTrafico;
        actor gerencia : GerenciaMovilidadAmbiente;
        actor autoridades : AutoridadesTransitoFiscalizacion;
        objective {
            doc /* Consultar indicadores agregados para apoyar decisiones de movilidad
                   y gestión ambiental. Caso opcional justificado por NEED-07 y NEED-09. */
        }
    }

    // B3 - Contexto de Caja Negra. No se descompone el interior del SoI.
    // La dirección y contenido de flujos se documenta en data/03_flujos_contexto_B3.csv.
    part contextoCajaNegra {
        part soi : PlataformaEcoTrafico;

        part entorno : EntornoVialAtmosferico;
        part gerencia : GerenciaMovilidadAmbiente;
        part operador : OperadorCentroControl;
        part analista : AnalistaMovilidadAmbiente;
        part ciudadano : CiudadanoConductor;
        part tecnico : PersonalOperacionMantenimiento;
        part administrador : AdministradorAutorizado;
        part conectividad : InfraestructuraConectividad;
        part analiticaFutura : ServicioAnaliticaFutura;
        part autoridades : AutoridadesTransitoFiscalizacion;
        part proveedorConectividad : ProveedorConectividad;
    }

    // Vista de contexto exportable como diagrama desde Syside.
    view contextoCajaNegraView {
        expose contextoCajaNegra;
    }
}