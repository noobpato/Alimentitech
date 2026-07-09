Feature: Actualización de normativas legales y parámetros de acreditación

  Como Supervisor de Calidad,
  quiero que el sistema actualice su información cada vez que haya un cambio con respecto a las leyes que implican la acreditación de los alimentos
  para asegurar que la información utilizada sea correcta y actualizada.

  Scenario Outline: Supervisor de Calidad quiere actualizar las normativas legales que utiliza Calidad 360°
    Given un Supervisor de Calidad requiere integrar normativas legales o trabajar con ellas
    When el Supervisor de Calidad verifica que utiliza la información normativa adecuada
    Then el sistema muestra el apartado de información legal "<normativa>" con sus detalles "<detalles>" y verifica el cumplimiento correspondiente "<cumpliento>"

    Examples:
      | normativa                                | detalles                                            | cumpliento |
      | Norma de Buenas Prácticas de Manufactura | Manufacturar con equipamineto acreditado            | Si         |
      | Requisitos de inocuidad alimentaria      | Todo alimento debe estar NO vencido                 | No         |
      | Normativa de almacenamiento de alimentos | Los almacenes deben ser limpiados semanalmente      | No         |
      | Procedimientos de control sanitario      | Todo procedimiento debe tener un Supervisor a cargo | Si         |

  Scenario Outline: INACAL cambia algún parámetro de acreditación de alimentos
    Given el Instituto Nacional de Calidad (INACAL) realiza un cambio en el parámetro "<parametro>"
    When un Supervisor de Calidad ingresa a Calidad 360°
    Then el sistema actualiza "<actualizado>" automáticamente los parámetros de acreditación según los nuevos cambios realizados por INACAL

    Examples:
      | parametro                            | actualizado |
      | Control de temperatura de alimentos  | Si          |
      | Requisitos de trazabilidad           | Si          |
      | Evaluación de calidad del producto   | Si          |
      | Condiciones de conservación          | Si          |