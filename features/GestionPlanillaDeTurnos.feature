# @Gestion-Planillas @Regresion @Ignore
@Ignore
@ToDo
@Smoke @GestionPlanillaDeTurnos
Feature: Crear planillas

  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak

  Scenario Outline:  Agregar una plantilla simple
    Given el usuario se encuentra en el dashboard
    And hace click en Gestion de turnos
    And hace click en Plantillas
    When el usuario hace click en Nueva plantilla
    And ingresa Id, nombre y elige sucursal <sucursal>
    And hace click en "Crear plantilla simple"
    And selecciona los dias laborales y crea el turno
    Then se verifica que la plantilla fue creada exitosamente
    Examples:

      | sucursal  |
      | Principal |

  Scenario Outline:  Agregar una plantilla personalizada
    Given el usuario se encuentra en el dashboard
    And hace click en Gestion de turnos
    And hace click en Plantillas
    When el usuario hace click en Nueva plantilla
    And ingresa Id, nombre y elige sucursal <sucursal>
    And hace click en "Crear plantilla personalizada"
    And selecciona los dias laborales y crea el turno
    Then se verifica que la plantilla fue creada exitosamente

    Examples:

      | sucursal  |
      | Principal |