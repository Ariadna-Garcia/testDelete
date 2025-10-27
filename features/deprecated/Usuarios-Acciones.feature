# @Usuarios-Acciones @Ignore
@Ignore
@Smoke @Colaboradores
Feature: Agregado de nuevo usuario en el dashboard - Fichap Web

  COMO usuario administrador de Fichap Web
  NECESITO poder acceder y realizar acciones de los usuarios registrados
  PARA visualizar, modificar y eliminar los datos de los mismos

  Background:
    Given esta en el dashboard y se hace click en pestaña "Usuarios"

  @UsuariosVisualizar
  Scenario Outline: Éxito al visualizar datos del usuario
    When el administrador hace click en el botón Visualizar del usuario objetivo cuyo correo es <Email>
    Then el sistema visualiza los datos <Nombre>, <Apellido>, <TipoDoc>, <NroDoc>, <Rol>, <CodigoPais>, <CodigoArea>, <telefono>, <NombreUsuario>, <Email>, <SucursalColaborador>, <SucursalesPermitidas>, <DireccionFisica>, <Piso>, <Departamento>, <Indicadores>, <Manzana>, <Localidad>, <CodigoPostal>, <Ciudad>, <Colaborador> del usuario


    Examples:
      | Nombre  | Apellido | TipoDoc | NroDoc   | Rol   | CodigoPais | CodigoArea | telefono | NombreUsuario | Email                  | SucursalColaborador | SucursalesPermitidas | DireccionFisica | Piso | Departamento | Indicadores | Manzana | Localidad | CodigoPostal | Ciudad  | Colaborador |
      | Agustín | Torres   | DNI     | 49049003 | Owner | 54         | 0261       | 4527415  | Fabtores      | fabiot21-bor@gmail.com | Principal           | Principal            |                 | 1    | 22           |             | 4       |           | 5500         | Mendoza | true        |

  @UsuariosModificar
  Scenario Outline: Éxito al modificar los datos del usuario
    When el administrador hace click en el botón Modificar del usuario objetivo cuyo correo es <EmailAnterior>
    And el administrador ingresa los nuevos datos del usuario <Nombre>, <Apellido>, <TipoDoc>, <NroDoc>, <Rol>, <CodigoPais>, <CodigoArea>, <telefono>, <NombreUsuario>, <Email>, <SucursalColaborador>, <SucursalesPermitidas>, <DireccionFisica>, <Piso>, <Departamento>, <Indicadores>, <Manzana>, <Localidad>, <CodigoPostal>, <Ciudad>, <Colaborador>
    And el administrador guarda los datos correctamente
    Then se visualiza cartel de modificación exitosa


    Examples:
      | Nombre  | Apellido   | TipoDoc | NroDoc | Rol     | CodigoPais | CodigoArea | telefono | NombreUsuario | Email      | SucursalColaborador | SucursalesPermitidas | DireccionFisica | Piso | Departamento | Indicadores | Manzana | Localidad | CodigoPostal | Ciudad  | EmailAnterior | Colaborador |
      | asfdgfh | adsfdghfgj | DNI     | 536574 | Manager | 54         | 0261       | 4135664  | wrestfgr      | qq@qwq.qwq | Principal           | Principal            | Moreno 548      | 1    | 22           | asdasd      | 4       | ciudad    | 5500         | Mendoza | qq@qq.wq      | true        |

  @UsuariosEliminar
  Scenario Outline: Éxito al eliminar al usuario seleccionado
    When el administrador hace click en el botón Eliminar del usuario objetivo cuyo correo es <Email>
    And presiona el botón de elminiar para confirmar la operación.
    Then el sistema visualiza la inexistencia del usuario con correo <Email>.


    Examples:
      | Email    |
      | qa@qa.qe |