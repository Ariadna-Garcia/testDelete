# @Informes @Regresion @Smoke @Abel4 @Corregir
@Smoke
@Ignore
@ToDo
Feature: Informes v1

  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
    Given si no existe se da de alta colaborador 99999999

  Scenario Outline: Leer un informe.
    # Given se da de alta un nuevo colaborador por api
    And el usuario tiene que tener un turno asignado a su dni <dni> <inicioTurno> <finTurno>
    And el usuario con dni <dni> realiza clockin <clockIn> <horaEntrada> <generacion>
    And el usuario con dni <dni> realiza clockOut <clockOut> <horaSalida> <generacion>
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
    And el sistema elimina por api turnos, asignaciones y usuario

    @Online
    Examples:
      | clockIn | clockOut | horaEntrada | horaSalida | inicioTurno | finTurno | sucursal  | usuario           | dni      | generacion |
      | -2      | -2       | 12:00       | 20:00      | 12:00       | 20:00    | Principal | Lippia Automation | 99999999 | Online     |
      | -3      | -3       | 12:00       | 20:00      | 12:00       | 20:00    | Principal | Lippia Automation | 99999999 | Online     |
      | -4      | -4       | 12:00       | 20:00      | 12:00       | 20:00    | Principal | Lippia Automation | 99999999 | Online     |

    @Offline
    Examples:
      | clockIn | clockOut | horaEntrada | horaSalida | inicioTurno | finTurno | sucursal  | usuario           | dni      | generacion |
      | -2      | -2       | 12:00       | 20:00      | 12:00       | 20:00    | Principal | Lippia Automation | 99999999 | Offline     |
      | -3      | -3       | 12:00       | 20:00      | 12:00       | 20:00    | Principal | Lippia Automation | 99999999 | Offline     |
      | -4      | -4       | 12:00       | 20:00      | 12:00       | 20:00    | Principal | Lippia Automation | 99999999 | Offline     |