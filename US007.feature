Feature: Disponibilidad y rendimiento del sistema

  Como Supervisor de Calidad,
  quiero que el sistema esté funcionando al 100% cuando lo esté utilizando
  para realizar mis actividades sin interrupciones.

  Scenario Outline: Supervisor de Calidad accede a diversas funciones de Calidad 360°
    Given un Supervisor de Calidad requiere que el sistema funcione sin interrupciones
    And puede acceder a las diferentes funciones del sistema
    When el Supervisor de Calidad accede a la función "<función>"
    Then el sistema carga la función y muestra el tiempo de respuesta correspondiente "<tiempo_respuesta>"

    Examples:
      | funcion                     | tiempo_respuesta |
      | Subir documentación         | 3 segundos       |
      | Consultar reportes          | 2 segundos       |
      | Visualizar incidentes       | 4 segundos       |
      | Buscar documentación        | 2 segundos       |

  Scenario Outline: Sistema recolecta información de sesión de un Supervisor de Calidad
    Given un Supervisor de Calidad posee múltiples funcionalidades dentro de Calidad 360°
    When utiliza la funcionalidad "<funcionalidad>"
    Then el sistema registra la información de la sesión con el evento "<evento>" para detectar futuros problemas

    Examples:
      | funcionalidad              | evento                     |
      | Subida de documentos       | Carga iniciada             |
      | Consulta de reportes       | Reporte generado           |
      | Búsqueda de documentos     | Consulta realizada         |
      | Gestión de incidentes      | Actividad registrada       |