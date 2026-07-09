Feature: Consulta de supervisores registrados y seguimiento de desempeño

  Como Gerente General,
  quiero saber la lista de los Supervisores de Calidad que usan el programa
  para controlar su trabajo y desempeño.

  Scenario Outline: Gerente General solicita información sobre los reportes de un Supervisor de Calidad
    Given el Gerente General desea conocer los documentos subidos por un Supervisor de Calidad
    And el Gerente General ingresa a la sección de supervisores registrados del programa
    When selecciona al Supervisor de Calidad "<supervisor>"
    And hace clic en la opción "Reportes y documentación generada"
    Then el sistema muestra los reportes generados "<cantidad_reportes_generados>" por el supervisor ordenados por fecha "<fecha>"

    Examples:
      | supervisor      | cantidad_reportes_generados | fecha    |
      | Carlos Mendoza  | 3                           | 03/08/26 |
      | Ana Torres      | 1                           | 05/09/26 |
      | Luis Ramírez    | 8                           | 01/02/26 |
      | María Salazar   | 4                           | 26/02/26 |

  Scenario Outline: Gerente General solicita el desempeño de un Supervisor de Calidad en específico
    Given el Gerente General desea conocer el desempeño de un Supervisor de Calidad
    And el Gerente General ingresa a la sección de supervisores registrados del programa
    When selecciona al Supervisor de Calidad "<supervisor>"
    And hace clic en la opción "Desempeño por jornada"
    Then el sistema muestra el desempeño "<porcentaje_desempeño>" correspondiente a la jornada "<jornada>"

    Examples:
      | supervisor      | desempeño | jornada |
      | Carlos Mendoza  | 75%       | Mañana  |
      | Ana Torres      | 33%       | Tarde   |
      | Luis Ramírez    | 67%       | Noche   |
      | María Salazar   | 21%       | Mañana  |