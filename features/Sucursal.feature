# @Empresa-Sucursal @Ignore @Regresion
@Smoke @Sucursal
@Ignore
@ToDo
Feature:Sucursal

  Background:
    Given esta en el dashboard y hace click en pestania "Empresa"
    And el usuario hace click en "Sucursal"

  @AgregarSucursal
  Scenario Outline: exito al agregar una Sucursal
    When el usuario hace click en "Agregar"
    And el usuario edita la imagen <imagen> de la empresa
    And el usuario ingresa los datos de la sucursal: <nombreSuc>, <codigoPaisSuc>, <codigoAreaSuc>, <telefonoSuc>, <direccionSuc>, <sucursalSuc>, <descripcionSuc>, <iDExternoSuc>, <zonaHorariaSuc>
    And el usuario ingresa nombre del responsable: <nombreRes>
    And el usuario hace click en "Agregar" sucursal
    Then el sistema confirma que agrego la sucursal con un <mensaje>

    Examples:
      | nombreSuc       | codigoPaisSuc | codigoAreaSuc | telefonoSuc | direccionSuc | sucursalSuc | descripcionSuc  | iDExternoSuc | zonaHorariaSuc | nombreRes | mensaje                   | imagen                      |
      | Sucursal Chacho | +54           | 54379         | 3794001122  | Corrientes   | Principal   | Nueva Sucursal  | 3764         | Buenos Aires   | Hector    | Sucursal creada con éxito | Imagenes/imagenSucursal.jpg |
      | Sin Direccion   | +54           | 54364         | 3794001122  |              | Principal   | Sin Direccion   | 3701         | Buenos Aires   | Hector    | Sucursal creada con éxito | Imagenes/imagenSucursal.jpg |
      | Sin Descripcion | +54           | 54364         | 3794001122  | Descripcion  | Principal   |                 | 3702         | Buenos Aires   | Hector    | Sucursal creada con éxito | Imagenes/imagenSucursal.jpg |
      | Sin IDExterno   | +54           | 54364         | 3794001122  | IDExterno    | Principal   | Sin IDExterno   | 3703         | Buenos Aires   | Hector    | Sucursal creada con éxito | Imagenes/imagenSucursal.jpg |
      | Sin ZonaHoraria | +54           | 54364         | 3794001122  | Chaco        | Principal   | Sin ZonaHoraria | 3704         | Buenos Aires   | Hector    | Sucursal creada con éxito | Imagenes/imagenSucursal.jpg |


  @EditarSucursalPorBusqueda
  Scenario Outline: exito al editar una Sucursal por busqueda del nombre
    When el usuario busca la sucursal por <nombreSuc>
    And el usuario hace click en el icono "Ver" sucursal
    And el usuario hace click en "Editar"
    And el usuario edita la imagen <imagen> de la empresa
    And el usuario edita los datos de la sucursal: <nombreSucEdit>, <codigoPaisSuc>, <codigoAreaSuc>, <telefonoSuc>, <direccionSuc>, <sucursalSuc>, <descripcionSuc>, <iDExternoSuc>, <zonaHorariaSuc>, <pisoSuc>, <departamentoSuc>, <manzanaSuc>, <paisSuc>, <ciudadSuc>, <localidadSuc>, <codigoPostalSuc>
    And el usuario edita los datos del responsable: <nombreRes>, <apellidoRes>, <codigoPaisRes>, <telefonoRes>, <emailRes>, <direccionRes>, <puestoCargoRes>, <paisRes>, <codigoAreaRes>
    And el usuario hace click en "Guardar"
    Then el sistema confirma que edito la sucursal con un <mensaje>

    Examples:
      | nombreSuc      | nombreSucEdit    | codigoPaisSuc | codigoAreaSuc | telefonoSuc | direccionSuc | sucursalSuc | descripcionSuc                     | iDExternoSuc | zonaHorariaSuc | pisoSuc | departamentoSuc | manzanaSuc | paisSuc   | ciudadSuc  | localidadSuc | codigoPostalSuc | nombreRes | apellidoRes | codigoPaisRes | codigoAreaRes | telefonoRes | emailRes                | direccionRes | puestoCargoRes | paisRes   | mensaje                        | imagen                            |
      | Sucursal Chaco | Sucursal Formosa | +54           | 54364         | 3794001122  | Corrientes   | Principal   | Se cambio el nombre de la sucursal | 3794         | Buenos Aires   | 1       | 2               | 4          | Argentina | Corrientes | Capital      | 3400            | Hector    | Zapata      | Argentina     | 54379         | 3794998877  | Pepe_Pompin@crowdAr.com | Corrientes   | Gerente        | Argentina | Sucursal actualizada con éxito | Imagenes/imagenSucursalEdited.jpg |

  @EditarSucursalDirectamente
  Scenario Outline: exito al editar una Sucursal buscando directamente
    When el usuario hace click en el icono "Ver" sucursal por <identificador>
    And el usuario hace click en "Editar"
    And el usuario edita la imagen <imagen> de la empresa
    And el usuario edita los datos de la sucursal: <nombreSucEdit>, <codigoPaisSuc>, <codigoAreaSuc>, <telefonoSuc>, <direccionSuc>, <sucursalSuc>, <descripcionSuc>, <iDExternoSuc>, <zonaHorariaSuc>, <pisoSuc>, <departamentoSuc>, <manzanaSuc>, <paisSuc>, <ciudadSuc>, <localidadSuc>, <codigoPostalSuc>
    And el usuario edita los datos del responsable: <nombreRes>, <apellidoRes>, <codigoPaisRes>, <telefonoRes>, <emailRes>, <direccionRes>, <puestoCargoRes>, <paisRes>, <codigoAreaRes>
    And el usuario hace click en "Guardar"
    Then el sistema confirma que edito la sucursal con un <mensaje>

    Examples:
      | identificador | nombreSucEdit       | codigoPaisSuc | codigoAreaSuc | telefonoSuc | direccionSuc | sucursalSuc | descripcionSuc                     | iDExternoSuc | zonaHorariaSuc | pisoSuc | departamentoSuc | manzanaSuc | paisSuc   | ciudadSuc  | localidadSuc | codigoPostalSuc | nombreRes | apellidoRes | codigoPaisRes | codigoAreaRes | telefonoRes | emailRes                | direccionRes | puestoCargoRes | paisRes   | mensaje                        | imagen                            |
      | 4DPZKLJ78G    | Sucursal Corrientes | +54           | 54364         | 3794001122  | Corrientes   | Principal   | Se cambio el nombre de la sucursal | 3794         | Buenos Aires   | 1       | 2               | 4          | Argentina | Corrientes | Capital      | 3400            | Hector    | Zapata      | Argentina     | 54379         | 3794998877  | Pepe_Pompin@crowdAr.com | Corrientes   | Gerente        | Argentina | Sucursal actualizada con éxito | Imagenes/imagenSucursalEdited.jpg |


  @EliminarSucursalPorBusqueda
  Scenario Outline: exito al eliminar una Sucursal
    When el usuario busca la sucursal por <nombreSuc>
    And el usuario hace click en el icono "Eliminar" sucursal
    And el usuario hace click en "Confirmar"
    Then el sistema confirma que elimino la sucursal con un <mensaje>

    Examples:
      | nombreSuc     | mensaje                      |
      | Sin IDExterno | Sucursal eliminada con éxito |

  @EliminarSucursalDirectamente
  Scenario Outline: exito al eliminar una Sucursal
    When el usuario hace click en el icono "Eliminar" sucursal por <identificador>
    And el usuario hace click en "Confirmar"
    Then el sistema confirma que elimino la sucursal con un <mensaje>

    Examples:
      | identificador | mensaje                      |
      | BG8UTR9XBT    | Sucursal eliminada con éxito |