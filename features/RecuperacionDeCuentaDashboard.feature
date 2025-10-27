# @Login-Recuperacion @Smoke @Ignore
@ToDo
@Ignore
@Smoke @RecuperacionDeCuentaDashboard
Feature: Como un usuario quiero dirigirme a la pantalla Dashboard

  Scenario Outline: Exito al recuperar contrasena en Dashboard
    Given El cliente se encuentra en la pantalla de login
    When el usuario hace click "ovidaste contraseña"
    And ver email
    And el usuario ingresa el <email>
    And el usuario hace click en "Recuperar"
    Then el sistema muestra que se envio el correo <mensaje>


    Examples:
      | email                 | mensaje                                     |
      | automation@fichap.com | Enviamos un mensaje a tu casilla de correo. |