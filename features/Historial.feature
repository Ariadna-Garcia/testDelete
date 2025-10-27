@Smoke @Historial

Feature: Crear una Marca Manual

  <b>Dado</b> que ingreso al historial de marcas de un colaborador <br/>
  <b>Cuando</b> agrego una marca manual con fecha de inicio y de fin <br/>
  <b>Puedo</b> agregar la marca manual exitosamente <br/>
  <br/>
  <b>Funcionalidades:</b>
  <ul>
  <li> ✅ crear marca manual.</li>
  <li> 🕑 editar marca </li>
  <li> 🕑 eliminar marca </li>
  <li> 🕑 ver marca </li>
  <li> 🕑 carga masiva </li>
  <li> 🕑 descargar marcas </li>
  <li> 🕑 eliminar seleccion de marcas. </li>
  </ul>

  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
    Given si no existe se da de alta colaborador 99999999

  @CargaDeJornadaManual
  Scenario Outline: Exito al crear Jornada Manualmente
    Given el usuario va a Colaboradores
    When se busca el colaborador de documento <dni>
    And el usuario clickea en Boton historial
    And el usuario clickea en Boton agregar de marcas
    # And el usuario se posiciona sobre el Boton agregar de marcas
    And el usuario ingresa a carga de Jornada manual
    And el usuario selecciona el inicio de la jornada
    And el usuario selecciona el fin de la jornada
    And el usuario clickea en Boton crear de Jornada Manual
    Then el usuario visualiza un mensaje de creacion con exito


    Examples:
      | dni      |
      | 99999999 |