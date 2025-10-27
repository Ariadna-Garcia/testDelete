# @EquipoColaboradoresDatosFamilia @Smoke @Regresion
  # Corregido el 29/6/2023
  # Depende de tener el colaborador creado
  # No lo elimina al finaliar ni elimina el familiar creado
  # No se rompe si ya hay yn familiar creado dado que sobre escribe los mismos campos
@DatosFamilia
@Smoke
Feature: Equipo Colaborador datos de familia Dashboard

  Background:
    # Given El cliente realiza el login con FichapCrowdar
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
          # And se da de alta un nuevo colaborador por api
    Given si no existe se da de alta colaborador 99999999

  @DatosFamilia
  Scenario Outline: éxito al editar los Datos Familiares de un colaborador
    When ingreso al empleado de documento <dni>
    And el usuario clickea en solapa legajo
    And el usuario clickea en familia
    And el usuario clickea sobre elemento boton Editar de familia en legajo
    And el usuario clickea en agregar familiar
    And el usuario ingresa primer nombre de familiar <pNombre>
    And el usuario ingresa segundo nombre de familiar <sNombre>
    And el usuario ingresa primer apellido de familiar <pApellido>
    And el usuario ingresa segundo apellido de familiar <sApellido>
    And el usuario ingresa relacion familiar <relacionFamiliar>
    And el usuario ingresa telefono del familiar <numeroTelFamiliar>
    And el usuario ingresa codigo pais familiar <codPais>
    And el usuario ingresa codigo area familiar <codArea>
    And el usuario clickea en guardar
    Then el sistema muestra un mensaje <mensaje>
    # Then el sistema elimina colaborador creado <dni>

    Examples:
      | dni      | tab     | pNombre | sNombre  | pApellido | sApellido | relacionFamiliar | numeroTelFamiliar | codPais | codArea | mensaje                                 |
      | 99999999 | Familia | German  | Santiago | Perez     | Gomez     | Hermano          | 12345678          | 54      | 261     | Los datos fueron actualizados con éxito |
