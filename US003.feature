Feature: Registro de documentación con fecha y hora

  Como Supervisor de Calidad,
  quiero registrar documentación a mi nombre con hora y fecha
  para tener registros más organizados.

  Scenario Outline: Supervisor de Calidad registra un nuevo archivo
    Given un Supervisor de Calidad necesita "<supervisor>" registrar nuevos archivos
    When registra el archivo "<archivo>" en el sistema
    Then el sistema almacena el archivo asociado al Supervisor con la fecha "<fecha>" y la hora "<hora>"

    Examples:
      | supervisor       | archivo                               | fecha       | hora  |
      | Carlos Mendoza   | Reporte_Inspeccion_Carnes.pdf         | 07/07/2026  | 08:30 |
      | Ana Torres       | Control_Temperatura_Lacteos.xlsx      | 07/07/2026  | 10:15 |
      | Luis Ramírez     | Informe_Productos_Frescos.docx        | 08/07/2026  | 14:45 |
      | María Salazar    | Acta_Verificacion_Bebidas.pdf         | 08/07/2026  | 16:20 |

  Scenario Outline: Supervisor de Calidad inicia sesión dentro de Calidad 360°
    Given un Supervisor de Calidad cuenta con una licencia activa de Calidad 360°
    When el Supervisor de Calidad ingresa el usuario "<usuario>" y la contraseña "<contrasena>"
    Then el sistema muestra la pantalla de inicio para Supervisores de Calidad

    Examples:
      | usuario          | contrasena     |
      | cmendoza         | Calidad#2026   |
      | atorres          | superpapa#01   |
      | lramirez         | Calidad360!:)  |
      | msalazar         | Inspeccion25@  |