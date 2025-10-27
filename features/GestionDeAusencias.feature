# @Dayoffs @Smoke @Regresion @Ignore
@Ignore
@GestionDeAusencias @Dayoffs
@Smoke
@ToDo
Feature: Gestion de Ausencias de un Colaborador

  <b>Dado</b> que ingreso como administrador <br/>
  <b>Cuando</b> ingreso a las solicitudes de licencias <br/>
  <b>Puedo</b> aprobar o rechazar las ausencias de un Colaborador <br/>

  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
    Given si no existe se da de alta colaborador 99999999
    # And si no tiene licencia crear licencia


  Scenario Outline: <autorizacion> con exito una licencia de un colaborador con las acciones rapidas
    And el usuario clickea en pestaña licencias
    # And se hace click en la pestana "Licencias"
    And el usuario clickea en boton solicitudes
    # And se hace click en el boton "Solicitudes"
    When se hace click en solapaa <Solapa>
    # Debe existir un filtro para el colaborador
    # And filtar solicitud de licencia por dni <dni>
    And se hace click en boton autorizacion <accionRapida> <opcion>
    Then el sistema muestra que no hay licencias pendientes <mensaje>
    And el sistema muestra que fue <autorizacion>


    Examples:
      | autorizacion | dni      | accionRapida      | opcion  | Solapa    | mensaje                       |
      | Aprobado     | 99999999 | aprobar-licencia  | Aceptar | Pendiente | Solicitud aprobada con éxito  |
      | Rechazado    | 99999999 | rechazar-licencia | Aceptar | Pendiente | Solicitud rechazada con éxito |