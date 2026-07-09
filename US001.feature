Feature: Guardado automático y recuperación de documentos

  Como Supervisor de Calidad,
  quiero que el sistema guarde automáticamente los cambios o posibles intentos de subir algún archivo
  para evitar algún contratiempo.

  Scenario Outline: Supervisor carga una versión anterior de un documento
    Given un Supervisor de Calidad termina de verificar un reporte de inspección de alimentos
    And el Supervisor de Calidad cuenta con versiones anteriores guardadas automáticamente del documento "<documento>"
    When el Supervisor de Calidad presiona el botón de publicar de la versión "<version>"
    Then el sistema debe subir el archivo sin algún contratiempo

    Examples:
      | documento                            | version |
      | Reporte_Inspeccion_Lacteos.pdf       | v1.0    |
      | Reporte_Inspeccion_Carnes.pdf        | v2.1    |
      | Reporte_Inspeccion_Frutas.pdf        | v3.0    |
      | Reporte_Inspeccion_Bebidas.pdf       | v1.5    |

  Scenario Outline: Falla el internet del Supervisor de Calidad mientras publica un archivo
    Given un Supervisor de Calidad presiona el botón para publicar el archivo "<archivo>"
    When el internet presenta una falla y el archivo no puede subirse
    Then el sistema retiene el archivo, muestra el mensaje "<mensaje>"
    And cuando la conexión se restablezca el archivo se subirá automáticamente

    Examples:
      | archivo                              | mensaje                                                       |
      | Reporte_Inspeccion_Lacteos.pdf       | Error de conexión. El archivo se publicará automáticamente.   |
      | Reporte_Inspeccion_Carnes.pdf        | No se pudo subir el archivo. Reintentando automáticamente.    |
      | Reporte_Inspeccion_Frutas.pdf        | Conexión perdida. El archivo quedó en espera de publicación.  |
      | Reporte_Inspeccion_Bebidas.pdf       | Error temporal de red. El archivo será publicado al reconectar. |