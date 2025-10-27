# @EquipoColaboradoresDatosLaborales @Smoke @Regresion @Corregido
@Smoke @DatosLaborales
Feature: Equipo Colaborador datos laborales Dashboard

  <b>Dado</b> que ingreso la seccion laboral de un colaborador <br/>
  <b>Cuando</b> edito los campos de la seccion <br/>
  <b>Los Datos</b> se actualizan correctamente <br/>
  <br/>
  <b>Funcionalidades:</b>
  <ul>
  <li> ✅ editar los datos laborales de un colaborador </li>
  <li> ✅ editar los datos salud de un colaborador </li>
  </ul>

  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
    Given si no existe se da de alta colaborador 99999999
    When ingreso al empleado de documento 99999999
    And ingresa a seccion laboral de legajo de colaborador
    # And el usuario clickea en solapa legajo
    # And el usuario clickea en laboral
    # And el usuario se desplaza hacia abajo
    And el usuario clickea en boton editar de laboral

  @DatosDeTrabajo
  Scenario Outline: editar los datos laborales de un colaborador
    And el usuario ingresa numero de legajo <legajo>
    And el usuario ingresa numero de indentificacion laboral <indetificacion>
    And el usuario ingresa Id colaborador <id>
   # And el usuario ingresa razon social <razonSocial>
    And el usuario ingresa numero seguro social <seguro>
    And el usuario ingresa email <email>
    And el usuario ingresa telefono laboral <teleLaboral>
    And el usuario ingresa numero de interno <interno>
    And el usuario selecciona ficha marca <fichaMarca>
    And el usuario selecciona si esta suspendido <suspencion>
    And el usuario clickea en guardar
    Then el sistema muestra un mensaje <mensaje>
  #  Then el sistema elimina colaborador creado <dni>


    Examples:
      | dni      | legajo | indetificacion | id  | razonSocial | seguro | email                   | teleLaboral | interno | fichaMarca | suspencion | mensaje                                 |
      | 99999999 | 123    | 456            | 789 | Crowdar     | Sancor | automation+1@fichap.com | 12345678    | 54      | No         | No         | Los datos fueron actualizados con éxito |

  @DatosDeSalud
  Scenario Outline: editar los datos salud de un colaborador
    And el usuario ingresa cobertura medica <cobertura>
    And el usuario ingresa fecha de control de salud <fechaControl>
    And el usuario ingresa codigo de seguro salud <codigo>
    And el usuario ingresa fecha carnet alimento <fechaCarnet>
    And el usuario ingresa seguro medico <seguroMedico>
    And el usuario ingresa obra social <obraSocial>
    And el usuario clickea en guardar
    Then el sistema muestra un mensaje <mensaje>
   # Then el sistema elimina colaborador creado <dni>


    Examples:
      | dni      | cobertura | fechaControl | codigo | fechaCarnet | seguroMedico | obraSocial   | mensaje                                 |
      | 99999999 | 123       | 2022-06-24   | 789    | 2022-06-24  | Sancor       | SwissMedical | Los datos fueron actualizados con éxito |