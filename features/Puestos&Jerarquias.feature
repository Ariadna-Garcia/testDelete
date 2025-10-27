@PuestosJerarquias
@Smoke
@Ignore
@ToDo
Feature: Empresa - Jerarquias
  <b>Dado</b> que quiero gestionar las jerarquias y puestos de mi empresa <br/>
  <b>Cuando</b> creo, edito o elimino un puesto o jerarquia <br/>
  <b>Espero</b> que los datos respeten el CRUD correctamente <br/>

  Background:
    Given esta en el dashboard y hace click en pestania "Empresa"
    And el usuario hace click en "Jerarquias"

  @AgregarJerarquia
  Scenario Outline: agregar una Jerarquia
    When el usuario ingresa los datos de la jerarquia: <titulo>, <id>, <tipo>, <sucursal>, <descripcion>
    And el usuario hace click en "Crear jerarquía" para crear una jerarquia
    Then el sistema confirma que creo la jerarquia con un <mensaje>

    Examples:
      | titulo            | id | tipo             | sucursal         | descripcion     | mensaje                     |
      | Prueba 1          | 99 | Gerente         | Gerente regional   | Prueba completa | Jerarquía creada con éxito |
#      | Sin ID            |    | Administrador   | Product manager    | sin id          |
#      | Sin Descripcion   | 98 | Directorio      | Product Owner      | sin descripcion |
#      | Sin IDescripcion  |    | Líder de equipo | Marketing Analyst  |                 |

  Scenario: agregar una Jerarquia por carga masiva

  Scenario: agregar una Puesto por carga masiva

  @AgregarPuesto
  Scenario Outline: agregar un Puesto
    When el usuario hace click en "Puestos"
    And el usuario ingresa los datos del puesto: <titulo>, <id>, <cargoSuperior>, <descripcion>
    And el usuario hace click en "Crear Puesto" para crear el puesto
    Then el sistema confirma que creo el puesto con un <mensaje>

    Examples:
      | titulo   | id | cargoSuperior | descripcion    | mensaje         |
      | Prueba 2 | 98 | Developer     | Creando Puesto | PositionCreated |


  @EditarJerarquiaPorBusqueda
  Scenario Outline: editar una Jerarquia por busqueda del titulo
    When el usuario busca la jerarquia-puesto por <titulo>
    And el usuario hace click en el icono "Editar" jerarquia-puesto
    And el usuario ingresa los datos de la jerarquia: <tituloEdit>, <id>, <tipo>, <sucursal>, <descripcion>
    And el usuario hace click en "Editar Jerarquia"
    Then el sistema confirma que edito la jerarquia con un <mensaje>

    Examples:
      | titulo   | tituloEdit      | id | tipo    | sucursal         | descripcion     | mensaje                         |
      | Prueba 1 | Prueba1 Editado | 99 | Gerente | Gerente regional | Prueba completa | Jerarquía actualizada con éxito |


  @EditarPuestoPorBusqueda
  Scenario Outline: editar un Puesto por busqueda del titulo
    When el usuario hace click en "Puestos"
    And el usuario busca la jerarquia-puesto por <titulo>
    And el usuario hace click en el icono "Editar" jerarquia-puesto
    And el usuario ingresa los datos del puesto: <tituloEdit>, <id>, <cargoSuperior>, <descripcion>
    And el usuario hace click en "Editar Puesto"
    Then el sistema confirma que edito el puesto con un <mensaje>

    Examples:
      | titulo   | tituloEdit      | id | cargoSuperior | descripcion     | mensaje            |
      | Prueba 1 | Prueba1 Editado | 99 | Developer     | Prueba completa | Puesto actualizado |


  @EditarJerarquiaDirectamente
  Scenario Outline: editar una Jerarquia buscando directamente
    When el usuario hace click en el icono "Editar" jerarquia-puesto por <titulo>
    And el usuario ingresa los datos de la jerarquia: <tituloEdit>, <id>, <tipo>, <sucursal>, <descripcion>
    And el usuario hace click en "Editar Jerarquia"
    Then el sistema confirma que edito la jerarquia con un <mensaje>

    Examples:
      | titulo   | tituloEdit      | id | tipo    | sucursal         | descripcion     | mensaje                         |
      | Prueba 1 | Prueba1 Editado | 99 | Gerente | Gerente regional | Prueba completa | Jerarquía actualizada con éxito |


  @EditarPuestoDirectamente
  Scenario Outline: editar un Puesto buscando directamente
    When el usuario hace click en "Puestos"
    And el usuario hace click en el icono "Editar" jerarquia-puesto por <titulo>
    And el usuario ingresa los datos del puesto: <tituloEdit>, <id>, <cargoSuperior>, <descripcion>
    And el usuario hace click en "Editar Puesto"
    Then el sistema confirma que edito el puesto con un <mensaje>

    Examples:
      | titulo   | tituloEdit      | id | cargoSuperior | descripcion     | mensaje            |
      | Prueba 1 | Prueba1 Editado | 99 | Developer     | Prueba completa | Puesto actualizado |


  @EliminarJerarquiaPorBusqueda
  Scenario Outline: eliminar una Jerarquia por busqueda
    When el usuario busca la jerarquia-puesto por <titulo>
    And el usuario hace click en el icono "Eliminar" jerarquia-puesto
    And el usuario hace click en "Confirmar"
    Then el sistema confirma que elimino la jerarquia con un <mensaje>

    Examples:
      | titulo   | mensaje                       |
      | Prueba 1 | Jerarquía eliminada con éxito |


  @EliminarPuestoPorBusqueda
  Scenario Outline:eliminar un Puesto por busqueda
    When el usuario hace click en "Puestos"
    And el usuario busca la jerarquia-puesto por <titulo>
    And el usuario hace click en el icono "Eliminar" jerarquia-puesto
    And el usuario hace click en "Confirmar"
    Then el sistema confirma que elimino el puesto con un <mensaje>

    Examples:
      | titulo   | mensaje                       |
      | Prueba 2 | Jerarquía eliminada con éxito |


  @EliminarJerarquiaDirectamente
  Scenario Outline: eliminar una Jerarquia directamente
    When el usuario hace click en el icono "Eliminar" jerarquia-puesto por <identificador>
    And el usuario hace click en "Confirmar"
    Then el sistema confirma que elimino la jerarquia con un <mensaje>

    Examples:
      | identificador | mensaje                       |
      | Prueba 1      | Jerarquía eliminada con éxito |


  @EliminarPuestoDirectamente
  Scenario Outline: eliminar un Puesto directamente
    When el usuario hace click en "Puestos"
    And el usuario hace click en el icono "Eliminar" jerarquia-puesto por <identificador>
    And el usuario hace click en "Confirmar"
    Then el sistema confirma que elimino el puesto con un <mensaje>

    Examples:
      | identificador | mensaje                    |
      | Prueba 2      | Puesto eliminado con éxito |