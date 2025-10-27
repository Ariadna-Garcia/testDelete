# @Login-Dashboard @Smoke @Regresion
@Smoke @LoginDashboard   @oki
Feature: Inicio de Sesion en Dashboard


  Scenario Outline: Iniciar sesión en Dashboard
    Given El cliente se encuentra en la pantalla de login
    When El cliente realiza el login con el username: <username> y password: <password>
    Then La pantalla Dashboard se despliega correctamente

    Examples:
      | username      | password   |
      | FichapCrowdar | 2zELQyuAak |

  Scenario: Iniciar sesión en Dashboard por API
    Given Login por api
    Then La pantalla Dashboard se despliega correctamente

  @LoginFallidoDashboard
  Scenario Outline: Iniciar sesión en Dashboard Fallido
    Given El cliente se encuentra en la pantalla de login
    When El cliente realiza el login con el username: <username> y password: <password>
    Then El cliente visualiza un mensaje de inicio fallido
    Examples:
      | username    | password     |
      | asdasdasdas | asdasdasdasd |