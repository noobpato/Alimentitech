Feature: Integración de términos legales y de acreditación

  Como Supervisor de Calidad,
  quiero que el sistema esté familiarizado con términos legales y/o de acreditación
  para facilitar la búsqueda de información relacionada con el sector de alimentación.

  Scenario Outline: Supervisor de Calidad realiza una búsqueda sobre algún término
    Given un Supervisor de Calidad desea que el sistema integre terminología relacionada con el rubro de "Alimentación"
    When el Supervisor de Calidad escribe un término "<termino>" en el buscador
    Then el sistema autocompleta la búsqueda y muestra resultados relacionados con una categoría "<categoría>"

    Examples:
      | termino                | categoría                 |
      | Limpieza               | Inocuidad alimentaria     |
      | Mantenimiento Continuo | Buenas Prácticas          |
      | Trazabilidad           | Control de productos      |
      | INACAL                 | Acreditación y normativa  |

  Scenario Outline: Supervisor de Calidad ingresa al sistema por primera vez
    Given un Supervisor de Calidad recibe una licencia activa de Calidad 360°
    When inicia sesión por primera vez con el usuario "<usuario>"
    Then el sistema muestra la pantalla de Términos y Condiciones con respaldo legal <acepto_TC> en su idioma "<idioma>"

    Examples:
      | usuario   | acepto_TC | idioma  |
      | cgarcia   | verdadero | Español |
      | ltorres   | verdadero | Ingles  |
      | amedina   | verdadero | Quechua |
      | rflores   | verdadero | Español |