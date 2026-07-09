Feature: Interfaz intuitiva y fácil de usar

  Como Gerente General,
  quiero que el sistema sea más intuitivo y fácil de usar
  para realizar mis actividades de manera eficiente.

  Scenario Outline: Gerente General revisa información de productos
    Given un Gerente General necesita utilizar el sistema
    And desea registrar y revisar información sobre los productos
    When selecciona la sección "<seccion>"
    Then el sistema muestra la información de forma sencilla, organizada e intuitiva "<informacion_lenguaje_sencillo>"

    Examples:
      | seccion                    | informacion_lenguaje_sencillo            |
      | Productos acreditados      | Consulta tus productos acreditados       |
      | Productos rechazados       | Consulta tus prodcutos rechazados        |
      | Reportes de calidad        | Para agregar un documento haz click aqui |
      | Historial de incidentes    | Selecciona un producto acredito          |

  Scenario Outline: Gerente General revisa documentación de Calidad 360°
    Given un Gerente General desea conocer a detalle las funcionalidades de Calidad 360°
    When consulta la documentación del módulo "<modulo>"
    Then el sistema muestra una guía con un lenguaje sencillo y detallado sobre dicho módulo "<guia_lenguaje_sencillo>"

    Examples:
      | modulo                        | guia_lenguaje_sencillo                               |
      | Gestión de documentos         | Muestra y agrega documentos de acreditacion          | 
      | Reportes e indicadores        | Contiene los reportes e indicadores de calidad       |
      | Gestión de supervisores       | Muestre el rendimiento y aportes de los supervisores |
      | Configuración del sistema     | Cambia las opciones del sistema según tus gustos     |