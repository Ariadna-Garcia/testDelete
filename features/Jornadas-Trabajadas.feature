# @Jornadas-Trabajadas @Ignore @Regresion
@Ignore
@ToDo
@Smoke
Feature: Visualizacion de Jornadas Trabajadas- Fichap Web

  COMO administrador de Fichap Web
  NECESITO necesito visualizar las jornadas trabajadas
  PARA gestionarlo el personal

  Background:
    Given esta en el dashboard y se hace click en pestaña "Informes"

  Scenario Outline:Exito al visualizar informe de un colaborador
    When el usuario hace click en "Jorndas Trabajadas"
    And el usuario ingresa colaborador <nombre> y <apellido>
    And el usuario hace click en "buscar"
    Then el sistema muestra la jornada trabajada de un colaborador <apellido>

    Examples:
      | nombre  | apellido | fechaInicio | fechaFin   |
      | ROMINA  | ALBERCA  | 2022-07-01  | 2022-07-18 |
      | FACUNDO | TORRES   | 2022-07-01  | 2022-07-18 |