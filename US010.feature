Feature: Recomendaciones para la conservación de alimentos

  Como Supervisor de Calidad,
  quiero que el sistema informe sobre mejores condiciones para alimentos en base a la información registrada
  para prolongar la conservación de dichos alimentos.

  Scenario Outline: Supervisor de Calidad necesita recomendaciones sobre el guardado de un alimento
    Given el Supervisor de Calidad registra información frecuentemente en el sistema
    And ingresa a la sección de alimentos registrados y documentados
    When selecciona el alimento "<alimento>"
    And consulta la sección de adecuadas condiciones de conservación
    Then el sistema muestra recomendaciones "<recomendacion>" para conservar el alimento de manera apropiada

    Examples:
      | alimento              | recomendacion                                        |
      | Leche fresca          | Conservar en refrigerador de eficiencia energética A |
      | Carne de res          | No exponer a temperaturas mayores a 30°C             |
      | Frutas tropicales     | Instalar sistemas que eliminen moscas de la fruta    |
      | Verduras refrigeradas | No dejar que las temperaturas lleguen a -20°C        |

  Scenario Outline: Supervisor consulta el tiempo que se gana aplicando las recomendaciones
    Given un Supervisor de Calidad recibe recomendaciones para conservar correctamente el alimento "<alimento>"
    When consulta el tiempo adicional de conservación obtenido con la recomendación
    Then el sistema muestra que el alimento puede conservarse "<tiempo_ganado>" adicionales aplicando las recomendaciones

    Examples:
      | alimento          | tiempo_ganado |
      | Leche fresca      | 3 días        |
      | Carne de res      | 5 días        |
      | Frutas tropicales | 4 días        |
      | Verduras frescas  | 2 días        |