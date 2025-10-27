@Fix @Ignore

Feature: fix
  Scenario Outline: metodo
    Given El cliente se encuentra en la pantalla de login
    And El cliente realiza el login con el username: <usuario> y password: <passwd>
    Given si no existe se da de alta colaborador 99999999
    When ingreso al empleado de documento 99999999

    @Online
    Examples:
      | usuario    | passwd          |
      | abelOwner  | Crowdar2023     |
