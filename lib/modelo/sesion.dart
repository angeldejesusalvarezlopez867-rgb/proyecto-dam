enum Rol { admin, productor, visualizador }

class Sesion {
  static bool _autenticado = false;
  static Rol _rol = Rol.visualizador;
  static String _usuarioActual = '';

  // estado de la sesión --> solo lectura desde fuera
  static bool get autenticado => _autenticado;
  static Rol get rol => _rol;
  static String get usuarioActual => _usuarioActual;

  static bool get esAdmin => _autenticado && _rol == Rol.admin;
  static bool get esProductor => _autenticado && _rol == Rol.productor;
  static bool get esVisualizador => !_autenticado || _rol == Rol.visualizador;

  //permisos por rol --> una sola regla para toda la aplicación
  static bool get puedeGestionarUsuarios => esAdmin;
  static bool get puedeGestionarCategorias => esAdmin;
  static bool get puedePublicarProductos => esProductor;

  //inicio y cierre de sesión
  static void iniciarSesion(String usuario, Rol rol) {
    _autenticado = true;
    _rol = rol;
    _usuarioActual = usuario;
  }

  static void iniciarProductor(String usuario) {
    iniciarSesion(usuario, Rol.productor);
  }

  static void cerrarSesion() {
    _autenticado = false;
    _rol = Rol.visualizador;
    _usuarioActual = '';
  }
}