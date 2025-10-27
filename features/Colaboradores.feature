# @Usuarios-Agregar @Ignore
@Ignore
@ToDo
@Smoke
@Colaboradores

  #### Creo que deberian unirse los features de bajaColaborador y carga masiva colaboradores,
  #### agregar carga simple de colaborador (este feature), visualizacion de datos en la lista de colaboradores y el funcionamiento de
  #### los botones ojito e historial.
Feature: Agregado de nuevo usuario en el dashboard - Fichap Web

  COMO usuario administrador de Fichap Web
  NECESITO agregar usuarios con distintas caracteristicas
  PARA dar permisos y limitar la accesibilidad a la web según lo amerite

  Background:
    Given esta en el dashboard y se hace click en pestaña "Usuarios"

  Scenario Outline: Éxito al agregar usuario con datos completos
    When el usuario hace click en el botón "Agregar"
    #And el usuario hace click en el switch del colaborador
    And el usuario agrega imagen <ImagenPath> referente de si mismo
    And el usuario agrega el nombre <Nombre> del usuario a agregar
    And el usuario agrega el apellido <Apellido> del usuario a agregar
    And el usuario agrega el nombree de usuario <NombreUsuario> del usuario a agregar
    And el usuario selecciona el tipo de documento <TipoDoc> del usuario a agregar
    And el usuario agrega el numero de documento <NroDoc> del usuario a agregar
    And el usuario selecciona el rol <Rol> del usuario a agregar
    And el usuario agrega el codigo pais <CodigoPais> del usuario a agregar
    And el usuario agrega el codigo de area <CodigoArea> del usuario a agregar
    And el usuario agrega el telefono <telefono> del usuario a agregar
    And el usuario agrega el correo electronico <Email> del usuario a agregar
    And el usuario selecciona de la sucursal del colaborador <SucursalColaborador>
    And el usuario selecciona de las sucursales permitidas <SucursalesPermitidas>
    And el usuario agrega la direccion fisica <DireccionFisica> del usuario a agregar
    And el usuario agrega el piso <Piso> del usuario a agregar
    And el usuario agrega el departamento <Departamento> del usuario a agregar
    And el usuario agrega la ciudad <Ciudad> del usuario a agregar
    And el usuario agrega idicadores adicionales <Indicadores> del usuario a agregar
    And el usuario agrega la manzana <Manzana> del usuario a agregar
    And el usuario agrega la localidad <Localidad> del usuario a agregar
    And el usuario agrega el codigo postal <CodigoPostal> del usuario a agregar
    And el usuario presiona el boton guardar
    Then el sistema visualiza el usuario agregado correctamente en la grilla de usuarios con su correo <Email>

    Examples:
      | Nombre | Apellido | TipoDoc | NroDoc   | Rol    | CodigoPais | CodigoArea | telefono | NombreUsuario | Email             | SucursalColaborador | SucursalesPermitidas | DireccionFisica | Piso | Departamento | Indicadores                       | Manzana | Localidad | CodigoPostal | Ciudad | ImagenPath                                |
      | Pepe   | Grillo   | DNI     | 45787543 | Viewer | 54         | 061        | 4583891  | PepeGrillo03  | qwerty2@allow.com | Principal           | Principal            | calle falsa 123 | 2    | 4            | casa color amarilla rejas blancas | 3       | cuatro    | 5464         | Madrid | src/main/resources/imagenes/persona_6.jpg |