# @EquipoColaboradoresDatosContrato @Smoke @Regresion
@Smoke
@DatosContrato
Feature: Equipo Colaborador datos de contrato Dashboard

  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
      # Given se da de alta un nuevo colaborador por api
    Given si no existe se da de alta colaborador 99999999

  @DatosLiquidacion
  Scenario Outline: éxito al editar los Datos Liquidacion de un colaborador
    When ingreso al empleado de documento <dni>
    And el usuario clickea en solapa legajo
    And el usuario clickea en contrato
    And el usuario clickea en editar
    And el usuario ingresa numero de cuenta <numeroCuenta>
    And el usuario ingresa banco <banco>
    And el usuario ingresa tipo de cuenta <tipoCuenta>
    And el usuario ingresa moneda <moneda>
    And el usuario ingresa cuenta empresa <cuentaEmpresa>
    And el usuario ingresa bancoDebitar <bancoEmpresa>
    And el usuario ingresa cbu <cbu>
    And el usuario ingresa alias <alias>
    And el usaurio ingresa codigo del banco <bancoCodigo>
    And el usuario ingresa grupo de vacaciones <grupoVacaciones>
    And el usuario seleciona frecuencia de pago <frecuenciaPago>
    And el usuario ingresa metodo de pago <metodoPago>
    And el usuario clickea en guardar
    Then el sistema muestra un mensaje <mensaje>
   # Then el sistema elimina colaborador creado <dni>


    Examples:
      | dni      | numeroCuenta | banco  | tipoCuenta | moneda | cuentaEmpresa | bancoEmpresa | cbu                     | alias       | bancoCodigo | grupoVacaciones | frecuenciaPago | metodoPago | mensaje                                 |
      | 99999999 | 123          | Nacion | CA         | Pesos  | CC            | Santander    | 12132131231321321321313 | alias.alias | 123456      | 5               | Diario         | Deposito   | Los datos fueron actualizados con éxito |

  @DatosGenerales
  Scenario Outline: éxito al editar los Datos Generales de un colaborador
    When ingreso al empleado de documento <dni>
    And el usuario clickea en solapa legajo
    And el usuario clickea en contrato
    And el usuario clickea en editar
    And el usuario ingresa caja de jubilacion <cajaJubilacion>
    And el usuario ingresa exoneracion de aportes <exoneracionAporte>
    And el usuario ingresa empresa <empresa>
    And el usuario ingresa fusion empresa <fusionEmpresa>
    And el usuario ingresa regimen horario <regimenHorario>
    And el usuario ingresa horas semanales <horasSemanales>
    And el usuario ingresa programa de inclusion <programaInclusion>
    And el usuario ingresa seguro de desempleo <seguroDesempleo>
    And el usaurio ingresa vale almuerzo <valeAlmuerzo>
    And el usuario ingresa boleto <boleto>
    And el usuario clickea en guardar
    Then el sistema muestra un mensaje <mensaje>
 #   Then el sistema elimina colaborador creado <dni>


    Examples:
      | dni      | cajaJubilacion | exoneracionAporte | empresa | fusionEmpresa | regimenHorario | horasSemanales | programaInclusion | seguroDesempleo | valeAlmuerzo | boleto | mensaje                                 |
      | 99999999 | 123            | Nacion            | CA      | Pesos         | CC             | Santander      | 231321321321313   | alias.alias     | 123456       | 5      | Los datos fueron actualizados con éxito |

  @DatosContrato
  Scenario Outline: éxito al editar los Datos Contrato de un colaborador
    When ingreso al empleado de documento <dni>
    And el usuario clickea en solapa legajo
    And el usuario clickea en contrato
    And el usuario clickea en editar
    And el usuario ingresa fecha de ingreso <fechaIngreso>
    And el usuario ingresa fecha de egreso <fechaEgreso>
    And el usuario ingresa fecha fin de periodo prueba <fechaPrueba>
    And el usuario selecciona tipo de contrato <tipoContrato>
    And el usuario selecciona turno por contrato <turnoContrato>
    And el usuario selecciona tipo de baja <tipoBaja>
    And el usuario selecciona situacion actual <situacionActual>
    And el usuario clickea en guardar
    Then el sistema muestra un mensaje <mensaje>
 #   Then el sistema elimina colaborador creado <dni>


    Examples:
      | dni      | fechaIngreso | fechaEgreso | fechaPrueba | tipoContrato | turnoContrato | tipoBaja     | situacionActual          | mensaje                                 |
      | 99999999 | 2022-12-02   | 2022-12-02  | 2022-12-02  | Remoto       | Ejemplo       | Ejemplo baja | Ejemplo situacion actual | Los datos fueron actualizados con éxito |

  @DatosDeducciones
  Scenario Outline: éxito al editar los Datos Deducciones de un colaborador
    When ingreso al empleado de documento <dni>
    And el usuario clickea en solapa legajo
    And el usuario clickea en contrato
    And el usuario clickea en editar
    And el usuario ingresa aportes jubilatorios <aportesJubilatorios>
    And el usuario ingresa fondo de solidaridad <fondoSolidaridad>
    And el usuario ingresa adicional fondo solidaridad <adicionalSolidaridad>
    And el usuario clickea en guardar
    Then el sistema muestra un mensaje <mensaje>
  #  Then el sistema elimina colaborador creado <dni>


    Examples:
      | dni      | aportesJubilatorios | fondoSolidaridad | adicionalSolidaridad | mensaje                                 |
      | 99999999 | ejemplo             | ejemplo          | ejemplo              | Los datos fueron actualizados con éxito |
