Feature: Consulta de documentación de calidad

  Como Gerente General,
  quiero obtener documentación de calidad
  para garantizar que mi supermercado cumpla con los requisitos fundamentales determinados por el Instituto Nacional de la Calidad.

  Scenario Outline: Gerente General quiere conocer más sobre Alimentitech
    Given un Gerente General desea obtener información de la empresa
    When registra la petición para consultar el documento "<documento>"
    Then el sistema muestra los archivos solicitados relacionados con un tema "<tema>"

    Examples:
      | documento                              | tema                               |
      | Presentacion_Alimentitech.pdf          | Información institucional          |
      | Mision_Vision_Alimentitech.pdf         | Misión y visión                    |
      | Manual_de_Calidad.pdf                  | Gestión de calidad                 |
      | Catalogo_de_Servicios.pdf              | Servicios ofrecidos                |

  Scenario Outline: Gerente General solicita documentación sobre la condición de su supermercado
    Given el Gerente General solicita la documentación de calidad del supermercado "<supermercado>"
    When el sistema detecta que no cumple con el requisito "<requisito>"
    Then el sistema genera un reporte general sobre la condición de los productos indicando el estado "<estado>"

    Examples:
      | supermercado        | requisito                               | estado       |
      | Metro San Borja     | Control de temperatura                  | No conforme  |
      | Metro Chorrillos    | Trazabilidad de productos               | Conforme     |
      | Metro Surco         | Condiciones de almacenamiento           | Observación  |
      | Metro SJL           | Registro de inspecciones sanitarias     | Conforme     |