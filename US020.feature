Feature: Generación de reportes de productos aprobados y rechazados

  Como Gerente General,
  quiero que el sistema me dé un reporte de productos aprobados y rechazados
  para evaluar el desempeño de los proveedores y el estado de los productos.

  Scenario Outline: Gerente General elige la selección de reportes
    Given un Gerente General necesita generar reportes de los niveles de aprobación "<nivel_aprobacion>" y rechazo del proveedor "<proveedor>"
    When selecciona el tipo de reporte "<tipo_reporte>"
    Then el sistema muestra los modelos de reportes disponibles
    And presenta el modelo seleccionado junto con el reporte generado

    Examples:
      | nivel_aprobacion | proveedor             | tipo_reporte                |
      | Alto             | Alimentos Andinos SAC | Reporte de aprobaciones     |
      | Medio            | Fresh Market Perú     | Reporte de rechazos         |
      | Alto             | AgroFoods EIRL        | Reporte consolidado         |
      | Bajo             | NutriPerú SAC         | Reporte por proveedor       |

  Scenario Outline: Gerente General solicita reporte de productos
    Given el sistema de gestión de calidad de alimentos se encuentra funcionando correctamente
    When el Gerente General solicita el reporte "<reporte>"
    Then el sistema genera un documento con el estado "<estado>" de los productos registrados "<cantidad_productos>"

    Examples:
      | reporte                     | estado      | cantidad_productos |
      | Reporte de productos        | Aprobado    | 10                 |
      | Reporte de productos        | Rechazado   | 23                 |
      | Reporte consolidado diario  | Aprobado    | 5                  |
      | Reporte consolidado semanal | Rechazado   | 12                 |