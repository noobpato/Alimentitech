Feature: Gestión autónoma de documentos de alimentos

  Como Gerente General,
  quiero un sistema que gestione los documentos de alimentos de forma constante y autónoma
  para mantener actualizados los registros sin intervención manual.

  Scenario Outline: Gerente General necesita autonomía dentro de Calidad 360°
    Given un Gerente General necesita que la documentación se registre automáticamente y de manera autónoma
    When el sistema recibe el documento "<documento>" y gestiona las aprobaciones e irregularidades detectadas
    Then el sistema automatiza el proceso de registro y almacena "<ruta_almacenamiento>" el documento directamente

    Examples:
      | documento                              | ruta_almacenamiento                      |
      | Registro_Control_Calidad_Lacteos.pdf   | Alimentitech/Metro/Refrigerables/Lacteos |
      | Informe_Inspeccion_Carnes.xlsx         | Alimentitech/Wong/Refrigerables/Carnes   |
      | Reporte_Estado_Frutas.docx             | Alimentitech/Mass/Plantas/Frutas         |
      | Documento_Verificacion_Bebidas.pdf     | Alimentitech/Mass/Liquidos/Bebidas       |

  Scenario Outline: Sistema registra alimentos mientras el Gerente General se encuentra fuera de línea
    Given un Gerente General cerró su sesión dentro de Calidad 360° "<estado_gerente>"
    And existen Supervisores de Calidad registrando alimentos
    When un Supervisor de Calidad registra el alimento "<alimento>" dentro de Calidad 360°
    Then el sistema registra el alimento correctamente "<estado_registro>" aunque la sesión del Gerente General se encuentre cerrada

    Examples:
      | estado_gerente | alimento              | estado_registro |
      | Offline        | Leche pasteurizada    | Registrado      |
      | Offline        | Carne de pollo        | Registrado      |
      | Offline        | Manzana fresca        | Registrado      |
      | Offline        | Yogurt natural        | Registrado      |