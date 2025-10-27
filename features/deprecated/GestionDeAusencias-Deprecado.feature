# @Ausencias-Solicitudes-AprobarRechazar @Ignore @Smoke @Regresion
@Deprecado
@Smoke
@Ignore

  # fue reemplazado. Si los metodos mencionados solo son usados aca. Eliminarlos.
Feature: Gestion de Ausencias de un Colaborador

  Scenario Outline: <Autorizacion> con éxito la ausencia de un colaborador
    Given  Login por api
    And se hace click en la pestana "Licencias"
    And se hace click en el boton "Solicitudes"
    When se hace click en solapaa <Solapa>
    And se hace click en "Checklist" sobre colaborador <Colaborador>
    And se hace click en boton autorizacion <Boton AR>
    And se hace click en boton confirmacion <Boton C>
    Then se visualiza el mensaje <Mensaje> en "Solicitudes"

    Examples:
      | Autorizacion | Colaborador     | Boton AR  | Boton C   | Mensaje                      | Solapa    |
      | Aprobar      | Marisa Gonzalez | Aprobar   | Confirmar | Solicitud aprobada con éxito | Pendiente |