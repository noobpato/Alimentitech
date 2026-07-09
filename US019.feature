Feature: Notificación de fechas de vencimiento de productos

  Como Supervisor de Calidad,
  quiero que el sistema notifique las fechas de vencimiento de los productos que están próximos a vencer
  para priorizar su salida y evitar mermas.

  Scenario Outline: Supervisor de Calidad necesita notificaciones automáticas
    Given un Supervisor de Calidad necesita que el sistema le notifique automáticamente cuando un lote esté próximo a vencer
    When el Supervisor de Calidad revisa el panel principal del sistema
    Then el sistema muestra una alerta crítica para el lote "<lote>" con días restantes "<dias_restantes>" para su vencimiento

    Examples:
      | lote      | dias_restantes |
      | LT-1001   | 7              |
      | LT-1035   | 5              |
      | LT-1088   | 3              |
      | LT-1120   | 1              |

  Scenario Outline: Supervisor de Calidad es notificado sobre la fecha de vencimiento de un producto
    Given un Supervisor de Calidad recibe una notificación sobre el producto "<producto>"
    When el Supervisor de Calidad ingresa a Calidad 360°
    Then el sistema muestra un panel con los productos próximos a vencer con fecha de vencimiento "<fecha_vencimiento>"

    Examples:
      | producto              | fecha_vencimiento |
      | Leche pasteurizada    | 15/07/2026        |
      | Yogurt natural        | 13/07/2026        |
      | Carne de res          | 11/07/2026        |
      | Queso fresco          | 10/07/2026        |