@Smoke @BajaColaborador @Ignore
Feature: Equipo baja colaborador desde Dashboard

    <b>Dado</b> que doy de doy de baja a un colaborador <br/>
    <b>Cuando</b> ingreso a Listado de Bajas <br/>
    <b>Quiero</b> poder ver, recuperar o eliminar al colaborador <br/>

  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
    And si existen colaboradores dados de baja con el documento 99999999 se elimina cada uno
    And si no existe se da de alta colaborador 99999999


  @BajaConEliminacion
  Scenario Outline: Exito al dar de baja a un colaborador por busqueda
    Given el usuario va a Colaboradores
    When se busca el colaborador de documento <dni>
    And el usuario clickea en boton dar de baja colaborador
    And el usuario ingresa la fecha <fecha> en el campo fecha de finalizacion en dar de baja
    And el usuario selecciona '<motivo>' de la lista de opciones 'lista de motivo de baja' del menu 'campo motivo de baja'
    And el usuario clickea en dar de baja
    Then el usuario verifica que no este en la lista de colaboradores <dni>
    And el usuario clickea en boton listado de bajas
    And se busca el colaborador de documento <dni>
    And el usuario elimina al colaborador
    And se busca el colaborador de documento <dni>
    Then el usuario valida si el elemento no hay datos en tabla es visible


    Examples:
      | dni      | fecha      | motivo         |
      | 99999999 | 2022-07-09 | Automatizacion |

  @BajaConDarDeAlta
  Scenario Outline: Dar de baja y Dar de alta
    Given el usuario va a Colaboradores
    When se busca el colaborador de documento <dni>
    And el usuario clickea en boton dar de baja colaborador
    And el usuario ingresa fecha de finalizacion <fecha>
    And el usuario selecciona '<motivo>' de la lista de opciones 'lista de motivo de baja' del menu 'campo motivo de baja'
    And el usuario clickea en dar de baja
    Then el usuario verifica que no este en la lista de colaboradores <dni>
    And el usuario clickea en boton listado de bajas
    And se busca el colaborador de documento <dni>
    And el usuario clickea en boton dar de alta
    And el usuario clickea en boton confirmar alta
    Then el usuario verifica que el colaborador no esta en la lista de bajas

    Examples:
      | dni      | fecha      | motivo         |
      | 99999999 | 2022-07-09 | Automatizacion |

  @BajaColaboradorVistaPerfil
  Scenario Outline: ver perfil de colaborador dado de baja
    Given el usuario va a Colaboradores
    When se busca el colaborador de documento <dni>
    And el usuario clickea en boton dar de baja colaborador
    And el usuario ingresa fecha de finalizacion <fecha>
    And el usuario selecciona un motivo <motivo>
    And el usuario clickea en dar de baja
    Given el usuario clickea en boton listado de bajas
    When el usuario clickea en boton ver de listado de bajas
    Then el usuario visualiza el perfil de el colaborador dado de baja

    Examples:
      | dni      | fecha      | motivo         |
      | 99999999 | 2022-07-09 | Automatizacion |

  @BajaColaboradorEliminarConBotonSuperior
  Scenario Outline: Eliminar colaborador dado de baja con boton superior
    Given el usuario va a Colaboradores
    And se busca el colaborador de documento <dni>
    And el usuario clickea en boton dar de baja colaborador
    And el usuario ingresa fecha de finalizacion <fecha>
    And el usuario selecciona un motivo <motivo>
    And el usuario clickea en dar de baja
    And el usuario va a Listado de bajas
    And se busca el colaborador de documento <dni>
    And el usuario clickea en boton eliminar seleccionados de listado de bajas
    And el usuario clickea sobre el span de contenido Aceptar
    Then el usuario valida si el mensaje Colaboradores eliminados con éxito es visible

    Examples:
      | dni      | fecha      | motivo         |
      | 99999999 | 2022-07-09 | Automatizacion |
