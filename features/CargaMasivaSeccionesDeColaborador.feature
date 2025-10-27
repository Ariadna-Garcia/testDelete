#@EquipoLegajosCargaMasiva @Regresion @Smoke @Probando
@CargaMasivaSeccionesDeColaborador
@Smoke
@Corregido # (11/7/2023)
Feature: Carga masiva en secciones de colaborador

  <b>Dado</b> que ingreso al perfil de un colaborador <br/>
  <b>Cuando</b> quiero agregar datos en alguna de las secciones <br/>
  <b>Puedo</b> realizar una carga masiva sobre la seccion elegida <br/>
  <br/>
  <b>Funcionalidades:</b>
  <ul>
  <li> ✅ carga masiva de datos de colaborador en seccion Personal </li>
  <li> ✅ carga masiva de datos de colaborador en seccion Laboral </li>
  <li> ✅ carga masiva de datos de colaborador en seccion Contacto </li>
  <li> ✅ carga masiva de datos de colaborador en seccion Contrato </li>
  <li> ✅ carga masiva de datos de colaborador en seccion Familia </li>
  </ul>
  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
    Given si no existe se da de alta colaborador 99999999

  Scenario Outline: Carga masiva en seccion <tab> en legajo de colaborador
    When ingreso al empleado de documento <dni>
    And el usuario clickea en solapa legajo
    And el usuario clickea en <tab>
    When el usuario clickea en boton de agregar
    And el usuario selecciona archivo para carga masiva legajo personal <archivo>
    And el usuario hace click "Importar"
    # Then el sistema muestra mensaje <mensaje>
    # Then el usuario valida si el mensaje <mensaje> es visible
    # Then el sistema elimina colaborador por <dni>

    Examples:
      | dni      | tab      | archivo               | mensaje |
      | 99999999 | Personal | EJEMPLO_PERSONAL.xlsx | éxito   |
      | 99999999 | Laboral  | EJEMPLO_LABORAL.xlsx  | éxito   |
      | 99999999 | Contacto | EJEMPLO_CONTACTO.xlsx | éxito   |
      | 99999999 | Contrato | EJEMPLO_CONTRATO.xlsx | éxito   |
      | 99999999 | Familia  | EJEMPLO_FAMILIA.xlsx  | éxito   |
