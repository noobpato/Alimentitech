Feature: Gestión automática de información mediante IA

  Como Gerente General,
  quiero que el sistema cuente con un gestionador automático potenciado por IA
  para que el proceso de revisión sea menos tedioso.

  Scenario Outline: Gerente General solicita un tipo de información
    Given un Gerente General desea realizar la revisión de información
    When solicita consultar únicamente la información de un tipo "<tipo_informacion>"
    Then la IA integrada del sistema filtra la información y muestra únicamente los resultados relacionados "<cantidad_resultados>"

    Examples:
      | tipo_informacion                  | cantidad_resultados |
      | Reportes de inspección            | 190                 |
      | Productos próximos a vencer       | 28                  |
      | Incidentes de calidad             | 7                   |
      | Documentación de acreditación     | 61                  |

  Scenario Outline: Gerente General automatiza procesos de revisión
    Given un Gerente General desea automatizar algunos procesos de revisión
    When configura la IA para mostrar únicamente un criterio "<criterio>"
    Then el sistema presenta solo la información solicitada mediante la IA "<información_econtrada>"

    Examples:
      | criterio                           | información_solicitada                         |
      | Reportes pendientes de aprobación  | {ReporteLeche.xlxs, ReporteFrutas.xlsx}        |
      | Documentos con observaciones       | {RefrigeracionDoc.docx, MatenimientoAgua.docx} |
      | Productos con alertas críticas     | {Leche, Rabano, Yogurt}                        |
      | Supervisores con mayor actividad   | {Claudia Ramos, Cesar Chavez, Alan Sanchez}    |