Feature: Consulta de información sobre productos rechazados

  Como Supervisor de Calidad,
  quiero que el sistema integre los datos o información por la que no se pudo realizar la adecuada aprobación de calidad sobre los productos
  para conocer las causas del rechazo y tomar las acciones correspondientes.

  Scenario Outline: Supervisor de Calidad desea conocer por qué un producto fue rechazado
    Given un Supervisor de Calidad presiona el botón "Detalles" del producto rechazado "<producto>"
    When el sistema recibe la petición
    And el sistema revisa los documentos no aceptados junto con los estándares establecidos por el Gerente General, los Supervisores de Calidad y el INACAL
    Then el sistema muestra un resumen indicando el motivo del rechazo "<motivo_rechazo>"

    Examples:
      | producto               | motivo_rechazo                          |
      | Leche de cabra         | Temperatura de conservación incorrecta  |
      | Carne de res           | Fecha de vencimiento próxima            |
      | Yogurt natural         | Etiquetado incompleto                   |
      | Pollo refrigerado      | Cadena de frío interrumpida             |

  Scenario Outline: Supervisor de Calidad recibe la lista de productos rechazados
    Given un Supervisor de Calidad desea conocer los productos rechazados
    When ingresa al apartado de productos rechazados dentro de Calidad 360°
    Then el sistema muestra el producto "<producto>" con el estado "<estado>"
    And cada producto dispone del botón "Detalles" para consultar la información del rechazo "<detalles_disponibles>"

    Examples:
      | producto               | estado    | detalles_disponibles |
      | Leche pasteurizada     | Rechazado | Si                   |
      | Carne de res           | Rechazado | Si                   |
      | Yogurt natural         | Rechazado | Si                   |
      | Pollo refrigerado      | Rechazado | Si                   |