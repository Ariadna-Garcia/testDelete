# @EquipoColaboradoresDatosContacto @Smoke @Regresion
@DatosContacto @Smoke
# @Ignore
@ToDo
@Probar
Feature: Equipo Colaborador datos de contacto

  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
      # Given se da de alta un nuevo colaborador por api
    Given si no existe se da de alta colaborador 99999999

  @DatosTelPrincipal
  Scenario Outline: Editar los Datos Contacto de un colaborador - Telefono Principal
    When ingreso al empleado de documento <dni>
    And el usuario clickea en solapa legajo
    And el usuario clickea en contacto
    And el usuario clickea en editar
    And el usuario seleciona tipo de telPrincipal <tipoTel>
    And el usuario ingresa numero de telefonoPrincipal <numeroTel>
    And el usuario ingresa codigo de paisPrincipal <codPais>
    And el usuario ingresa codigo de areaPrincipal <codArea>
    And el usuario clickea en guardar
    Then el sistema muestra un mensaje <mensaje>
 #   Then el sistema elimina colaborador creado <dni>

    Examples:
      | opcion    | dni      | tipoTel | numeroTel | codPais | codArea | mensaje                                 |
      | Principal | 99999999 | Movil   | 12345678  | 54      | 261     | Los datos fueron actualizados con éxito |

  @DatosTelSecunario
  Scenario Outline: Editar los Datos Contacto de un colaborador - Telefono Secundario
    #When el usuario clickea en colaboradores
    #And el usuario selecciona nro de documento del empleado <dni>
    When ingreso al empleado de documento <dni>
    And el usuario clickea en solapa legajo
    And el usuario clickea en contacto
    And el usuario clickea en editar
    And el usuario seleciona tipo de telSecundario <tipoTel>
    And el usuario ingresa numero de telefonoSecundario <numeroTel>
    And el usuario ingresa codigo de paisSecundario <codPais>
    And el usuario ingresa codigo de areaSecundario <codarea>
    And el usuario clickea en guardar
    Then el sistema muestra un mensaje <mensaje>
#    Then el sistema elimina colaborador creado <dni>

    Examples:
      | opcion     | dni      | tipoTel | numeroTel | codPais | codarea | mensaje                                 |
      | Secundario | 99999999 | Movil   | 12345678  | 54      | 261     | Los datos fueron actualizados con éxito |

  @DatosDomicilioPrincipal
  Scenario Outline: Editar los Datos Contacto de un colaborador - Domicilio Principal.
    #When el usuario clickea en colaboradores
    #And el usuario selecciona nro de documento del empleado <dni>
    When ingreso al empleado de documento <dni>
    And el usuario clickea en solapa legajo
    And el usuario clickea en contacto
    And el usuario clickea en editar
    And el usuario ingresa numero principal <nro>
    And el usuario ingresa tipo de docimicilio principal <tipoDomicilio>
    And el usuario ingresa piso principal <piso>
    And el usuario ingresa departamento principal <departamento>
    And el usuario ingresa manzana principal <manzana>
    And el usuario ingresa barrio principal <barrio>
    And el usuario ingresa ciudad principal <ciudad>
    And el usuario ingresa localidad principal <localidad>
    And el usuario ingresa codigo postal principal <cp>
    And el usuario ingresa pais principal <pais>
    And el usuario ingresa estado principal <estado>
    And el usuario clickea en guardar
    Then el sistema muestra un mensaje <mensaje>
#    Then el sistema elimina colaborador creado <dni>

    Examples:
      | opcion    | dni      | nro | tipoDomicilio | piso | departamento | manzana | barrio | ciudad  | localidad | cp   | pais      | estado  | mensaje                                 |
      | Principal | 99999999 | 123 | propio        | 2    | H            | A       | Alguno | Mendoza | Capital   | 5500 | Argentina | Mendoza | Los datos fueron actualizados con éxito |

  @DatosDomicilioSecundario
  Scenario Outline: Editar los Datos Contacto de un colaborador - Domicilio Secundario
    #When el usuario clickea en colaboradores
    #And el usuario selecciona nro de documento del empleado <dni>
    When ingreso al empleado de documento <dni>
    And el usuario clickea en solapa legajo
    And el usuario clickea en contacto
    And el usuario clickea en editar
    And el usuario ingresa tipo de docimicilio secundario <tipoDomicilio>
    And el usuario ingresa piso secundario <piso>
    And el usuario ingresa departamento secundario <departamento>
    And el usuario ingresa manzana secundario <manzana>
    And el usuario ingresa barrio secundario <barrio>
    And el usuario ingresa ciudad secundario <ciudad>
    And el usuario ingresa localidad secundario <localidad>
    And el usuario ingresa codigo postal secundario <cp>
    And el usuario ingresa pais secundario <pais>
    And el usuario ingresa estado secundario <estado>
    And el usuario clickea en guardar
    Then el sistema muestra un mensaje <mensaje>
 #   Then el sistema elimina colaborador creado <dni>

    Examples:
      | opcion    | dni      | tipoDomicilio | piso | departamento | manzana | barrio | ciudad  | localidad | cp   | pais      | estado  | mensaje                                 |
      | Principal | 99999999 | propio        | 2    | H            | A       | Alguno | Mendoza | Capital   | 5500 | Argentina | Mendoza | Los datos fueron actualizados con éxito |

  @DatosEmail @Probando
  Scenario Outline: Editar los Datos Contacto de un colaborador - Emails.
    #When el usuario clickea en colaboradores
    #And el usuario selecciona nro de documento del empleado <dni>
    When ingreso al empleado de documento <dni>
    And el usuario clickea en solapa legajo
    And el usuario clickea en contacto
    And el usuario clickea en editar
    And el usuario rellena con datos validos: <emailPrincipal> <emailSecundario>
    And el usuario clickea en guardar
    # And el usuario clickea sobre el button de contenido Guardar
   # Then el usuario valida que los emails <emailPrincipal> y <emailSecundario> se guardaron correctamente
   # Then el sistema muestra un mensaje <mensaje>
   # Then el usuario valida si el mensaje <mensaje> es visible
  #  Then el sistema elimina colaborador creado <dni>

    Examples:
      | opcion    | dni      | emailPrincipal        | emailSecundario         | mensaje                                 |
      | Principal | 99999999 | automation@fichap.com | automation+1@fichap.com | Los datos fueron actualizados con éxito |
