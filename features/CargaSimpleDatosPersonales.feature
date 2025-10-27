# @EquipoColaboradoresDatosPersonales @Regresion @Smoke
@Smoke @DatosPersonales
Feature: Equipo Colaborador datos personales Dashboard

  <b>Dado</b> que ingreso la seccion personal de un colaborador <br/>
  <b>Cuando</b> edito los campos de la seccion <br/>
  <b>Los Datos</b> se actualizan correctamente <br/>
  <br/>
  <b>Funcionalidades:</b>
  <ul>
  <li> ✅ editar datos personales de un empleado </li>
  <li> ✅ editar informacion adicional de un empleado </li>
  <li> ✅ editar permisos de un empleado </li>
  </ul>

  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
    Given si no existe se da de alta colaborador 99999999
    When ingreso al empleado de documento 99999999
    And el usuario clickea en solapa legajo
    And el usuario clickea en personal
    And el usuario se desplaza hacia abajo
    And el usuario clickea en boton editar de personal

  @SeccionDatosPersonales
  Scenario Outline: editar datos personales de un empleado
    And el usuario se desplaza hacia arriba
    And se ingresa Primer Nombre <PNombre>
    And se ingresa Segundo Nombre <SNombre>
    And se ingresa Primer Apellido <PApellido>
    And se ingresa Segundo Apellido <SApellido>
    And se selecciona Genero <Genero>
    And se selecciona Fecha de Nacimiento <FNacimiento>
    And el usuario clickea en guardar
    Then se visualiza ficha general del empleado
  #  Then el sistema elimina colaborador creado <dni>


    Examples:
      | PNombre | SNombre | PApellido | SApellido | Genero   | FNacimiento |
      | Susana  | Ana     | Aranda    | Perez     | Femenino | 29-03-1984  |

  @InformacionAdicional
  Scenario Outline: editar informacion adicional de un empleado
    And se selecciona Pais de Nacimiento <PNacimiento>
    And se selecciona Nacionalidad <Nacionalidad>
    And se ingreasa ciudad de nacimiento <ciudad>
    And se selecciona tipo de documento <tipoDocumento>
    And se ingresa Numero de Documento <NDocumento>
    And se selecciona Vencimiento de Documento <VDocumento>
    And se selecciona Estado Civil <ECivil>
    And se selecciona Nivel de Estudio <NivelEst>
    And se ingresa Idioma <Idioma>
    And se selecciona Nombre de Usuario <UserName>
    And se selecciona Discapacidad <Discapacidad>
    And el usuario clickea en guardar
    Then se visualiza ficha general del empleado
 #   Then el sistema elimina colaborador creado <dni>


    Examples:
      | Nacionalidad | PNacimiento | ciudad  | tipoDocumento   | NDocumento | VDocumento | ECivil   | NivelEst | Idioma | UserName | Discapacidad           |
      | Chile        | Argentina   | Mendoza | N° de Documento | 99999999   | 2022-06-20 | Casado/a | Master   | ingles | Aleman   | Discapacidad sensorial |

  @Permisos
  Scenario Outline: editar permisos de un empleado
    And se selecciona el rol <rol>
    And se edita email de colaborador <email>
    And se edita sucursal colaborador <sucursal>
    And el usuario clickea en guardar
    Then se visualiza ficha general del empleado
  #  Then el sistema elimina colaborador creado <dni>


    Examples:
      | rol    | email             | sucursal  |
      | Viewer | ejemplo@gmail.com | Principal |
