@Smoke @Sueldos
Feature: Liquidacion y Sueldos

  Background:
    Given El cliente se encuentra en la pantalla de login
    Given El cliente realiza el login con el username: FichapCrowdar y password: 2zELQyuAak

  @CargarLiquidacion
  Scenario Outline: Crear liquidacion de sueldo exitoso
    Given el usuario clickea en Empresa
    When el usuario hace click en Sueldos
    And el usuario clickea en + Nueva
    And el usuario ingresa titulo 'PruebaLiquidacion' de la liquidacion
    And se ingresa "Mes" <Mes>, Anio <Anio>, "Tipo" <Tipo>, "Periodo" <Periodo>
    And el usuario hace click en Crear liquidacion
    Then el usuario visualiza la liquidacion creada buscando por <titulo>
    And el usuario clickea en Boton Eliminar
    And el usuario clickea en Boton confirmar eliminacion
    Then el usuario verifica que se eliminó la liquidacion buscando por <titulo>

    Examples:
      | Mes   | Anio | Tipo   | Periodo | titulo            |
      | Abril | 2023 | Sueldo | Mensual | PruebaLiquidacion |

  @CargarRecibo
  Scenario Outline: Exito al agregar colaboradores a la liquidacion de sueldo
    Given el usuario clickea en Empresa
    When el usuario hace click en Sueldos
    And el usuario clickea en + Nueva
    And el usuario ingresa titulo 'PruebaLiquidacion' de la liquidacion
    And se ingresa "Mes" <Mes>, Anio <Anio>, "Tipo" <Tipo>, "Periodo" <Periodo>
    And el usuario hace click en Crear liquidacion
    When el usuario clickea en Sueldos
    And se hace click en el ojo de la liquidacion del mes <Mes>
    And el usuario clickea en Cargar
    And se ingresa el "Código de identificación laboral" <Codigo de identificación laboral>
    And se carga el archivo correspondiente al bono de sueldo <Archivo>
    And el usuario clickea en Cargar Archivo
    And se visualiza el colaborador con la liquidacion de sueldo asignada
    And el usuario clickea en Confirmar
    Then el usuario verifica que se cargo la liquidacion al colaborador
    And el usuario clickea en Sueldos
    And el usuario busca la liquidacion por <titulo>
    And el usuario clickea en Boton Eliminar
    And el usuario clickea en Boton confirmar eliminacion
    Then el usuario verifica que se eliminó la liquidacion buscando por <titulo>

    Examples:
      | Mes   | Anio | Tipo   | Periodo | titulo            | Codigo de identificación laboral | Archivo     |
      | Abril | 2023 | Sueldo | Mensual | PruebaLiquidacion | CUIT (AR)                        | sueldos.pdf |