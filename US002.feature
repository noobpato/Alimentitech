Feature: Visualización del historial de incidentes de productos

  Como Supervisor de Calidad,
  quiero obtener una gráfica del historial de incidentes ocurridos en los productos
  para analizar su comportamiento y facilitar la toma de decisiones.

  Scenario Outline: Supervisor de Calidad solicita la gráfica de los incidentes registrados
    Given un Supervisor de Calidad cuenta con una licencia activa de Calidad 360°
    When el Supervisor de Calidad solicita la gráfica del historial de incidentes registrados en los productos "<cantidad_productos>"
    Then el sistema muestra la distribución de incidentes "<cantidad_incidentes>" registrados según el día durante el inicio de operaciones del supermercado "<fecha>"

    Examples:
      | cantidad_productos | cantidad_incidentes | fecha       |
      | 0                  | 0                   | 01/07/2026  |
      | 284                | 1                   | 02/07/2026  |
      | 783                | 1                   | 03/07/2026  |
      | 1337               | 5                   | 04/07/2026  |

  Scenario Outline: Supervisor de Calidad aplica un filtro a la gráfica de incidentes
    Given un Supervisor de Calidad visualiza la gráfica de incidentes en el sistema
    When el Supervisor de Calidad selecciona la opción "Filtrar" por la fecha "<fecha>"
    Then el sistema muestra únicamente los incidentes registrados "<cantidad_incidentes>" en la fecha seleccionada

    Examples:
      | fecha       | cantidad_incidentes |
      | 01/07/2026  | 0                   |
      | 02/07/2026  | 1                   |
      | 03/07/2026  | 0                   | 
      | 04/07/2026  | 4                   |