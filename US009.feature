Feature: Sistema de notificaciones y recordatorios

  Como Supervisor de Calidad,
  quiero un sistema de alertas (notificaciones) integrado al sistema
  para recibir recordatorios de mis actividades pendientes.

  Scenario Outline: Sistema determina cuándo notificar a un Supervisor de Calidad
    Given el Supervisor de Calidad necesita recordatorios
    When el sistema registra la notificación "<notificación>"
    And calcula la hora programada "<hora_notificación>"
    Then el sistema envía la notificación al usuario en el momento indicado

    Examples:
      | notificación                              | hora_notificación |
      | Subir reporte de inspección diaria        | 08:00             |
      | Verificar productos refrigerados          | 10:30             |
      | Revisar incidentes registrados            | 14:00             |
      | Publicar documentación pendiente          | 16:45             |

  Scenario Outline: Sistema determina las prioridades de las notificaciones
    Given el Supervisor de Calidad tiene una serie de recordatorios próximos dentro de Calidad 360°
    When el sistema evalúa la prioridad del recordatorio "<recordatorio>"
    Then el sistema envía primero la notificación con prioridad "<prioridad>"

    Examples:
      | recordatorio                              | prioridad |
      | Vencimiento de documentación              | Alta      |
      | Inspección sanitaria programada           | Alta      |
      | Revisión de reportes semanales            | Media     |
      | Actualización de documentación interna    | Baja      |