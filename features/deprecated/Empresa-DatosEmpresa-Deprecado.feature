# @Empresa-DatosEmpresa @Smoke @Regresion @Ignore
@Smoke
@Ignore
@ToDo
Feature: Datos Empresa editar de la empresa

  Background:
    Given esta en el dashboard y hace click en pestania "Empresa"
    And el usuario hace click en "Datos de la empresa"

  @Deprecado
  Scenario Outline: exito al editar los Datos de la Empresa
    When el usuario hace click en "Editar"
    And el usuario edita la imagen <imagen> de la empresa
    And el usuario ingresa los datos de la empresa: <nombreEmpresa>, <direccion>, <indicacionAdicional>, <piso>, <departamento>, <manzana>, <pais>, <ciudad>, <localidad>, <codigoPostal>, <moneda>, <zonaHoraria>, <idioma>, <razonSocial>, <identificacionLaboral>
    And el usuario hace click en "Guardar"
    Then el sistema confirma los cambios con un <mensaje>

    Examples:
      | nombreEmpresa | direccion    | indicacionAdicional | piso | departamento | manzana | pais      | ciudad        | localidad | codigoPostal | moneda | zonaHoraria                    | idioma  | razonSocial | identificacionLaboral | mensaje                                                | imagen                     |
      | Gestión HR    | Buenos Aires | Fitz Roy 1923       | 3    | 1            | 4       | Argentina | Villa Urquiza | Este      | 1427         | Pesos  | America/Argentina/Buenos_Aires | Español | Gestion HR  | 789                   | Los datos de la companía fueron actualizados con éxito | Imagenes/imagenEmpresa.jpg |

  @ActualizarPlan
  Scenario Outline: exito al actualizar la suscripcion de la Empresa
    When el usuario hace click en "Suscripciones"
    And el usuario elige su <plan>, y la <cantidad> de empleados
    And el usuario hace click en "Actualizar Plan"
    #Then el sistema confirma los cambios con un <mensaje>

  Examples:
    | plan     | cantidad |
    | STARTER  | 500      |
    | BUSINESS | 1000     |