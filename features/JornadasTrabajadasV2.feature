# @Informes @Regresion @Smoke
@Smoke @JornadasTrabajadas
@Ignore
@ToDo
Feature: Informes v2

  @Informe
  Scenario Outline: Leer un informe.
    Given El cliente se encuentra en la pantalla de login
    And El cliente realiza el login con el username: <username> y password: <password>
#    And el usuario con dni <dni> realiza clockin <clockIn> <horaEntrada> <generacion>
#    And el usuario con dni <dni> realiza clockOut <clockOut> <horaSalida> <generacion>
    When el usuario hace click en Informes
    And elije jornadas trabajadas
    And selecciona sucursal <sucursal>
    And selecciona usuario <usuario> <dni>
    And el usuario ingresa fecha inicio <clockIn> y fecha actual
    And el usuario hace click en la "lupa"
    And el usuario hace click en "Editar columnas"
    And el usuario hace click en "Limpiar filtros"
    And el usuario selecciona "n de documento", "nombre", "apellido", "fecha" y "duracion de la jornada"
    And el usuario hace click en "aceptar"
    Then el sistema muestra datos del usuario con la fecha y duracion de una jornada <dni>
  #  And el sistema elimina por api turnos, asignaciones y usuario

    @Online
    Examples:
      | clockIn | clockOut | horaEntrada | horaSalida | username  | password     | sucursal  | usuario    | dni      | generacion |
      | -2      | -2       | 12:00       | 20:00      | abelOwner | Crowdar2023  | Principal | abel owner | 40096416 | Online     |
      | -3      | -3       | 12:00       | 20:00      | 12:00       | 20:00    | Principal | Lippia Automation | 99999999 | Online     |
      | -4      | -4       | 12:00       | 20:00      | 12:00       | 20:00    | Principal | Lippia Automation | 99999999 | Online     |

    @Offline
    Examples:
      | clockIn | clockOut | horaEntrada | horaSalida | inicioTurno | finTurno | sucursal  | usuario           | dni      | generacion |
      | -2      | -2       | 12:00       | 20:00      | 12:00       | 20:00    | Principal | Lippia Automation | 99999999 | Offline     |
      | -3      | -3       | 12:00       | 20:00      | 12:00       | 20:00    | Principal | Lippia Automation | 99999999 | Offline     |
      | -4      | -4       | 12:00       | 20:00      | 12:00       | 20:00    | Principal | Lippia Automation | 99999999 | Offline     |