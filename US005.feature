Feature: Carga rápida de documentos

  Como Supervisor de Calidad,
  quiero subir como mínimo 5 documentos de forma rápida y sin complicaciones
  para optimizar el tiempo de registro de la documentación.

  Scenario Outline: Supervisor de Calidad quiere subir 5 documentos
    Given un Supervisor de Calidad necesita subir como mínimo 5 archivos
    And desea realizar el proceso sin ninguna complicación
    When carga documentos "<cantidad_documentos>" en un tiempo menor a un tiempo maximo "<tiempo_maximo>"
    Then el sistema muestra la cantidad de documentos subidos y el estado de carga "<estado_carga>"

    Examples:
      | cantidad_documentos | tiempo_maximo | estado_carga |
      | 5                   | 10 minutos    | Completada   |
      | 6                   | 9 minutos     | Completada   |
      | 8                   | 8 minutos     | Completada   |
      | 10                  | 7 minutos     | Completada   |

  Scenario Outline: Supervisor de Calidad desea subir sus archivos pendientes
    Given un Supervisor de Calidad tiene archivos pendientes "<cantidad_archivos_pendientes>" por subir
    When sube los archivos al sistema
    Then el proceso finaliza con un tiempo de ejecución "<rendimiento>"
    And se muestra el estado "<resultado>"

    Examples:
      | cantidad_archivos_pendientes | rendimiento | resultado      |
      | 5                            | Rápido      | Subidos        |
      | 14                            | Fluido      | Subidos        |
      | 7                            | Rápido      | Subidos        |
      | 12                           | Fluido      | Subidos        |