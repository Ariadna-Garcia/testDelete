@Smoke @AdministracionDeLicencias

Feature: Administracion de licencias

  <b>Dado</b> que como quiero gestionar licencias a un colaborador desde su perfil<br/>
  <b>Cuando</b> ingreso a la seccion de licencias <br/>
  <b>Quiero</b> poder crear, aprobar, rechazar y eliminar sus licencias<br/>
  <br/>
  <b>Funcionalidades: cada escenario incluye ver y eliminar la licencia. </b>
  <ul>
  <li> ✅ Cargar una licencia por dia completo (incluye ver y eliminar licencia pendiente) </li>
  <li> ✅ Cargar una licencia por hora </li>
  <li> 🕑 Aprobar licencia pendiente (incluye ver y eliminar licencia aprobada) </li>
  <li> 🕑 Rechazar licencia pendiente (incluye ver y eliminar licencia rechazada ) </li>
  <li> 🕑 Rechazar licencia Aprobada y aprobar licencia rechazada </li>
  </ul>

  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
    And si no existe se da de alta colaborador 99999999
    # 1. Va hasta seccion licencias pendientes
    When el usuario va a Colaboradores
    And se busca el colaborador de documento 99999999
    And el usuario clickea en boton ver perfil de colaborador
    And el usuario clickea en solapa licencias
    And el usuario hace click en la solapa Pendientes

  @CrearLicenciaDeTipo:DiaCompleto
  Scenario Outline: Cargar licencia de un colaborador por dia completo
    # 2. Crea una licencia
    And el usuario clickea en agregar licencia
    And el usuario clickea en dia completo
    And el usuario ingresa la fecha de inicio <fechaInicio>
    And el usuario ingresa la fecha de fin <fechaFin>
    And el usuario selecciona motivo <motivo>
    And el usuario ingresa descripcion <descripcion>
    And el usuario clickea en crear solicitud
   # And el sistema muestra la solicitud con estado <estado>
    # And el usuario verifica que la accion en licencia fue realizada con exito
    # 3. Visualiza la licencia pendiente
    # And el usuario clickea en icono ver common
    # And el usuario verifica que se visualiza la licencia pendiente
    # And el usuario clickea en cerrar visualizacion
    # 4. Elimina la licencia pendiente
    And el usuario clickea en icono eliminar common
    Then el usuario valida si el mensaje <Mensaje> es visible

    Examples:
      | fechaInicio | fechaFin   | motivo     | descripcion      | Mensaje                              |
      | 2022-12-22  | 2023-12-22 | Vacaciones | Test De Licencia | La solicitud fue eliminada con éxito |

  @CrearLicenciaDeTipo:PorHora
  Scenario Outline: Cargar licencia de un colaborador por hora
    # 2. Crea licencia de tipo por hora
    And el usuario clickea en agregar licencia
    And el usuario selecciona motivo <motivo>
    And el usuario clickea en por horas
    And el usuario ingresa la fecha de inicio <fechaInicio>
    And el usuario ingresa la hora de inicio <horaInicio>
    And el usuario ingresa la hora de fin <horaFin>
    And el usuario ingresa descripcion <descripcion>
    And el usuario clickea en crear solicitud
    # And el sistema muestra la solicitud con estado <estado>
    # 3. Elimina la licencia creada
    And el usuario clickea en icono eliminar common
    Then el usuario valida si el mensaje <Mensaje> es visible

    Examples:
      | fechaInicio | horaInicio | horaFin | motivo  | descripcion      | Mensaje                              |
      | 2022-12-22  | 09:00      | 13:00   | Estudio | Test De Licencia | La solicitud fue eliminada con éxito |

  @AprobarLicenciaPendiente @Ignore
  Scenario Outline: Aprobar licencia pendiente
    # 2. Crea una licencia licencias pendientes
    And el usuario clickea en agregar licencia
    And el usuario clickea en dia completo
    And el usuario ingresa la fecha de inicio <fechaInicio>
    And el usuario ingresa la fecha de fin <fechaFin>
    And el usuario selecciona motivo <motivo>
    And el usuario ingresa descripcion <descripcion>
    And el usuario clickea en crear solicitud
    # And el sistema muestra la solicitud con estado Pendiente
    # 4. Aprobar licencia pendiente
    And el usuario clickea en icono aprobar common
    And el usuario clickea sobre el span de contenido Aceptar
    And el usuario visualiza un mensaje de solicitud actualizada con exito
    # 4. Visualiza la licencia aprobada
    And el usuario hace click en la solapa Aprobadas
    And el usuario clickea en icono ver common
    And el usuario verifica que se visualiza la licencia pendiente
    And el usuario clickea en cerrar visualizacion
    # 5. elimina la licencia aprobada
    And el usuario clickea en icono eliminar common
    Then el usuario valida si el mensaje <Mensaje> es visible

    Examples:
      | fechaInicio | fechaFin   | motivo     | descripcion      | Mensaje                              |
      | 2022-12-22  | 2023-12-22 | Vacaciones | Test De Licencia | La solicitud fue eliminada con éxito |

  @RechazarLicenciaPendiente @Ignore
  Scenario Outline: Aprobar licencia pendiente
    # 2. Crea una licencia licencias pendientes
    And el usuario clickea en agregar licencia
    And el usuario clickea en dia completo
    And el usuario ingresa la fecha de inicio <fechaInicio>
    And el usuario ingresa la fecha de fin <fechaFin>
    And el usuario selecciona motivo <motivo>
    And el usuario ingresa descripcion <descripcion>
    And el usuario clickea en crear solicitud
    # And el sistema muestra la solicitud con estado Pendiente
    # 4. Rechazar licencia pendiente
    And el usuario clickea en icono rechazar common
   # And el usuario verifica que la licencia fue rechazada
    And el usuario clickea sobre el span de contenido Aceptar
    # 5. Aprobar licencia rechazada # Este flujo se hace porque no se pueden eliminar licencias rechazadas y necesitamos eliminar la licencia como postcondicion.
    And el usuario hace click en la solapa Rechazadas
    And el usuario clickea en icono aprobar common
    And el usuario clickea sobre el span de contenido Aceptar
    # 6. Eliminar licencia aprobada
    And el usuario hace click en la solapa Aprobadas
    And el usuario clickea en icono eliminar common
    Then el usuario valida si el mensaje <MensajeEliminacionExitosa> es visible

    Examples:
      | fechaInicio | fechaFin   | motivo     | descripcion      | MensajeEliminacionExitosa            |
      | 2022-12-22  | 2023-12-22 | Vacaciones | Test De Licencia | La solicitud fue eliminada con éxito |

  @RechazarLicenciaAprobada_y_AprobarLicenciaRechazada @Ignore
  Scenario Outline: Rechazar licencia Aprobada y aprobar licencia rechazada
    # 2. Crea una licencia licencias pendientes
    And el usuario clickea en agregar licencia
    And el usuario clickea en dia completo
    And el usuario selecciona motivo <motivo>
    And el usuario ingresa la fecha de inicio <fechaInicio>
    And el usuario ingresa la fecha de fin <fechaFin>
    And el usuario ingresa descripcion <descripcion>
    And el usuario clickea en crear solicitud
   # And el sistema muestra la solicitud con estado <estado>
    # 3. Aprobar licencia pendiente
    And el usuario clickea en icono aprobar common
    And el usuario clickea sobre el span de contenido Aceptar
    And el usuario visualiza un mensaje de solicitud actualizada con exito
    # 4. Rechazar licencia aprobada
    And el usuario hace click en la solapa Aprobadas
    And el usuario clickea en icono rechazar common
    And el usuario clickea sobre el span de contenido Aceptar
    # 5. Aprobar licencia rechazada
    And el usuario hace click en la solapa Rechazadas
    And el usuario clickea en icono aprobar common
    And el usuario clickea sobre el span de contenido Aceptar
    # 6. Eliminar licencia aprobada
    And el usuario hace click en la solapa Aprobadas
    And el usuario clickea en icono eliminar common
    # Then el usuario visualiza un mensaje que se eliminó correctamente
    Then el usuario valida si el mensaje <Mensaje> es visible

    Examples:
      | fechaInicio | fechaFin   | motivo     | descripcion      | Mensaje                              |
      | 2022-12-22  | 2023-12-22 | Vacaciones | Test De Licencia | La solicitud fue eliminada con éxito |

