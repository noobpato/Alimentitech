Feature: Notificación de productos próximos al vencimiento

  Como Gerente General,
  quiero que el sistema me notifique cuando un producto está próximo al vencimiento
  para poder designar a un Supervisor de Calidad con tiempo.

  Scenario Outline: Gerente General necesita recordatorios sobre las próximas fechas de vencimiento
    Given un Gerente General solicita un sistema de notificaciones integrado en Calidad 360°
    And desea evitar olvidar fechas importantes como vencimientos de productos, acreditaciones o actualización de documentos
    When el Gerente General recibe la notificación "<notificación>" e ingresa al sistema
    Then el sistema muestra la información relevante en el tiempo determinado "<tiempo_alerta>"

    Examples:
      | notificación                                  | tiempo_alerta |
      | Producto lácteo próximo a vencer        | 3 días antes  |
      | Documento de acreditación por renovar   | 7 días antes  |
      | Carne refrigerada próxima a vencer      | 2 días antes  |
      | Actualización de manual de calidad      | 5 días antes  |

  Scenario Outline: Sistema muestra al Gerente General el historial de fechas de vencimiento próximas
    Given un Gerente General recibe una alerta de inminente vencimiento del producto "<producto>"
    When aparece la interfaz con las condiciones y causas de la alarma
    Then el sistema muestra el historial de notificaciones "<notificaciones>" relacionadas con una categoría "<categoría>"

    Examples:
      | producto                 | notificaciones | categoría                    |
      | Leche pasteurizada       | 2              | Fecha de vencimiento         |
      | Carne de res refrigerada | 1              | Conservación del producto    |
      | Yogurt natural           | 10             | Control de almacenamiento    |
      | Queso fresco             | 0              | Cadena de frío               |