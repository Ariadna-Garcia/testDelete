@Smoke @CargaMasivaColaboradores
Feature: Carga masiva de colaboradores

  <b>Dado</b> que quiero actualizar los datos de un colaborador<br/>
  <b>Cuando</b> cuando adjunto la planilla para carga masiva<br/>
  <b>Y</b> seleniono una opcion de sobreescritura<br/>
  <b>Entonces</b> quiero que los datos se actualicen correctamente<br/>
  <br/>
  <b>Funcionalidades:</b>
  <ul>
  <li> ✅ carga masiva sin sobreescritura </li>
  <li> ✅ carga masiva con sobreescritura </li>
  </ul>

  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
    And si no existe se da de alta colaborador 99999999
    When ingreso al empleado de documento 99999999
    And ingresa a seccion laboral de legajo de colaborador
    # And el usuario clickea en solapa legajo
    # And el usuario clickea en laboral
    # And el usuario se desplaza hacia abajo
    And el usuario clickea en boton editar de laboral
    And el usuario escribe test_de_sobreescritura en el campo nro legajo de laboral
    And el usuario clickea en boton guardar common
    And el usuario va a Colaboradores

  @CargaMasivaSinSobreescritura
  Scenario Outline:carga masiva sin sobreescritura
  #  Given el usuario selecciona el archivo <archivo2>
  #  And el usuario clickea en importar
  #  And el usuario clickea en confirmar carga masiva
  #  Then el sistema muestra mensaje <mensaje>

    And el usuario abre Carga Masiva
    Given el usuario selecciona el archivo <archivo>
    When el usuario clickea en boton de switch de sobreescritura
    And el usuario clickea en importar
    # And el usuario clickea en confirmar carga masiva
    # And el usuario clickea sobre el boton de contenido Confirmar
    And se confirman los datos para la carga masiva de colaboradores
    # Then el sistema muestra mensaje <mensaje>
    # And el usuario busca al colaborador por <nombre>
    And se busca el colaborador de documento 99999999
    And el usuario clickea en boton ver perfil de colaborador
    And ingresa a seccion laboral de legajo de colaborador
    # And el usuario clickea en solapa legajo
    # Then el usuario verifica que no se visualiza 'Educación Primaria' en Nivel de estudio
    Then el usuario verifica que el campo nro legajo de laboral (get) contiene test_de_sobreescritura


    Examples:
      | archivo                 | mensaje                           |
      | DATOS_CARGA_MASIVA.xlsx | Los datos fueron actualizados con éxito |

  @CargaMasivaConSobreescritura
  Scenario Outline:carga masiva con sobreescritura
  #  Given el usuario selecciona el archivo <archivo2>
  #  And el usuario clickea en importar
  #  And el usuario clickea en confirmar carga masiva
  #  Then el sistema muestra mensaje <mensaje>
  #  And el usuario busca al colaborador por <nombre>
  #  And el usuario clickea en boton ver perfil de colaborador
  #  And el usuario clickea en solapa legajo
  #  Then el usuario verifica que se visualiza 'Educación  Secundaria' en Nivel de estudio

    And el usuario abre Carga Masiva
    Given el usuario selecciona el archivo <archivo>
    And el usuario clickea en importar
    # And el usuario clickea en confirmar carga masiva
    # And el usuario clickea sobre el boton de contenido Confirmar
    And se confirman los datos para la carga masiva de colaboradores
    # Then el sistema muestra mensaje <mensaje>
    And se busca el colaborador de documento 99999999
    And el usuario clickea en boton ver perfil de colaborador
    And ingresa a seccion laboral de legajo de colaborador
    # And el usuario clickea en solapa legajo
    #And el usuario clickea en laboral
    # Then el usuario valida que el campo nro legajo de laboral (get) no contiene test_de_sobreescritura
    Then el usuario verifica que el campo nro legajo de laboral (get) contiene 99999999

    Examples:
      | archivo                 | mensaje                           |
      | DATOS_CARGA_MASIVA.xlsx | Los datos fueron actualizados con éxito |