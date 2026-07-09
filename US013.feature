Feature: Historial de procesos realizados por Supervisores de Calidad

  Como Gerente General,
  quiero que el sistema me muestre el historial acerca de la cantidad de procesos realizados por los Supervisores
  para evaluar el trabajo y desempeño realizado dentro del supermercado.

  Scenario Outline: Gerente General necesita un gráfico del trabajo de los Supervisores de Calidad
    Given un Gerente General cuenta con una licencia activa de Calidad 360°
    When el Gerente General solicita una gráfica de los proces realizados "<cantidad_procesos_realizados>" por los Supervisores de Calidad "<cantidad_supervisores>"
    Then el sistema muestra la distribución de procesos registrados según el día durante el inicio de operaciones del supermercado

    Examples:
      | cantidad_supervisores    | fecha       | cantidad_procesos_realizados |
      | 10                       | 07/07/2026  | 15                           |
      | 10                       | 08/07/2026  | 20                           |
      | 11                       | 09/07/2026  | 12                           |
      | 9                        | 10/07/2026  | 18                           |

  Scenario Outline: Gerente General solicita conocer el trabajo realizado de los Supervisores de Calidad con más detalle
    Given un Gerente General desea conocer con detalle los procesos del historial de los Supervisores de Calidad
    When el Gerente General ingresa al apartado de procesos realizados por Supervisores
    Then el sistema muestra la documentación asociada al proceso "<proceso>"
    And el sistema muestra el Supervisor de Calidad "<supervisor>" a cargo de dicho proceso
    
    Examples:
    | proceso                           | supervisor      |
    | Registro de inspecciones          | Carlos Mendoza  |
    | Control de productos ingresados   | Ana Torres      |
    | Reportes de incidentes            | Luis Ramírez    |
    | Verificación de almacenamiento    | María Salazar   |