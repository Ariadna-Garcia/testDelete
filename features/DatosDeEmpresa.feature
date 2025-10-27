@DatosDeEmpresa
@Probar

Feature: Datos de Empresa

    <b>Dado</b> que quiero editar los datos de mi empresa <br/>
    <b>Cuando</b> edito cada dato de la seccion datos de empresa <br/>
    <b>Espero</b> que los datos se actualicen correctamente <br/>

  Scenario Outline: Actualizar datos de empresa
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
    When el usuario va a Empresa
    And el usuario va a Datos de empresa
    And el usuario clickea en boton editar de datos de empresa
    When el usuario edita la <imagen> de la empresa
    And el usuario escribe <nombreEmpresa> en el campo nombre de datos de empresa
    And el usuario escribe <direccion> en el campo direccion de datos de empresa
    And el usuario escribe <indicacionAdicional> en el campo indicaciones de datos de empresa
    And el usuario escribe <piso> en el campo piso de datos de empresa
    And el usuario escribe <departamento> en el campo departamento de datos de empresa
    And el usuario escribe <manzana> en el campo manzana de datos de empresa
    And el usuario selecciona 'Argentina' de la lista de opciones 'pais de datos de empresa' del menu 'Lista de pais de datos de empresa'
    And el usuario escribe <ciudad> en el campo ciudad de datos de empresa
    And el usuario escribe <localidad> en el campo localidad de datos de empresa
    And el usuario escribe <codigoPostal> en el campo codigoPostal de datos de empresa
    And el usuario escribe <moneda> en el campo moneda de datos de empresa
    And el usuario selecciona 'GMT-3' de la lista de opciones 'zonaHoraria de datos de empresa' del menu 'lista de zona horaria de datos de empresa'
    And el usuario escribe <idioma> en el campo idioma de datos de empresa
    And el usuario escribe <razonSocial> en el campo razonSocial de datos de empresa
    And el usuario escribe <identificacionLaboral> en el campo identificacionLaboral de datos de empresa
    And el usuario escribe <nombreDatoPatronal> en el campo nombre Registros Patronales de datos de empresa
    And el usuario escribe <codigoDeIdentificacionFiscalDatoPatronal> en el campo Identificacion fiscal Registros Patronales de datos de empresa
    And el usuario hace click en "Guardar"
    Then el sistema confirma los cambios con un mensaje emergente

    Examples:

      | nombreEmpresa | direccion    | indicacionAdicional | piso | departamento | manzana  | ciudad        | localidad | codigoPostal | moneda | idioma  | razonSocial | identificacionLaboral | nombreDatoPatronal | codigoDeIdentificacionFiscalDatoPatronal | imagen                                 |
      | Gestión HR    | Buenos Aires | Fitz Roy 1923       | 3    | 1            | 4        | Villa Urquiza | Este      | 1427         | Pesos  | Español | Gestion HR  | 789                   |                    |                                          | src/main/resources/imagenes/imgEmp.png |

