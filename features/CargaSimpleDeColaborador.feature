# @EquipoColaboradoresNuevos @Smoke @Regresion @Corregido
@Smoke @CargaSimpleDeColaborador @Probar
Feature: Agregar nuevo colobarador por formulario Dashboard
# Depende de los datos del colaborador
# Depende de si existe un colaborador anterior con el mismo documento
  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak
    And el existe el colaborador 99999997 se da de baja

  Scenario Outline: Exito al agregar un empleado al equipo
   # When el usuario clickea en colaboradores
    When el usuario va a Colaboradores
    And el usuario clickea en + agregar
    And el usuario clickea en colaborador
    And se ingresa nombre <Nombre>
    And se ingresa apellido <Apellido>
    And se selecciona de documento <TipoDoc>
    And se ingresa numero de documento <NroDoc>
    And se ingresa un nombre de usuario aleatorio
    And se ingresa un email aleatorio
    And se selecciona sucursal <Sucursal>
    And el usuario clickea en agregar
    # Si el email ya esta en uso o si algun campo es distinto debemos cambiarlo.
    Then se visualiza mensaje <Mensaje>
    # Then el sistema elimina colaborador por <NroDoc>

    Examples:
      | Nombre | Apellido | TipoDoc | NroDoc   | Sucursal  | Mensaje                        |
      | Juan   | Perez    | DNI     | 99999997 | Principal | Colaborador creado con éxito |