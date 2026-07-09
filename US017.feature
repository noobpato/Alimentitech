Feature: Almacenamiento de expedientes de productos acreditados

  Como Gerente General,
  quiero que el sistema permita almacenar información sobre productos que han sido acreditados
  para contar con un expediente que contribuya a alguna circunstancia.

  Scenario Outline: Gerente General solicita un expediente de calidad de productos
    Given un Gerente General cuenta con una licencia activa de Calidad 360°
    And existe información de productos acreditados de su supermercado
    When el Gerente General solicita el expediente del producto "<producto>"
    Then el sistema genera un expediente que incluye la política "<politica>", el plan de higiene "<plan_higiene>" y el contro de temperatura "<control_temperatura>"

    Examples:
      | producto              | politica                          | plan_higiene                | control_temperatura |
      | Leche pasteurizada    | Política de inocuidad alimentaria | Plan de higiene diario      | 4 °C                |
      | Carne de res          | Política de control de calidad    | Plan de limpieza semanal    | -2 °C               |
      | Yogurt natural        | Política de trazabilidad          | Plan de desinfección        | 5 °C                |
      | Queso fresco          | Política de conservación          | Plan de higiene preventiva  | 3 °C                |

  Scenario Outline: Gerente General registra datos de un producto
    Given un Gerente General desea ingresar un producto a Calidad 360°
    When registra el producto "<producto>" con un código "<codigo>"
    Then el sistema incorpora la información al expediente "<expediente>", el cual podrá ser consultado posteriormente

    Examples:
      | producto              | codigo    | expediente        |
      | Leche pasteurizada    | ALM-1001  | EXP-2026-001      |
      | Carne de res          | CHU-1002  | EXP-2026-002      |
      | Yogurt natural        | MIE-1003  | EXP-2026-003      |
      | Queso fresco          | CRJ-1004  | EXP-2026-004      |