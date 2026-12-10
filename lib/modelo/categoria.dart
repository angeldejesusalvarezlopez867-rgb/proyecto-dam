class Categoria {
  final int id;
  String nombre;
  int color;

  Categoria({
    required this.id,
    required this.nombre,
    required this.color,
  });

  static int _siguienteId = 4;

  static final List<Categoria> _items = [
    Categoria(id: 1, nombre: "Destacado", color: 0xFF591B2B),
    Categoria(id: 2, nombre: "Productos", color: 0xFF591B2B),
    Categoria(id: 3, nombre: "Categorias", color: 0xFF591B2B),

    // Categoria(id: 2, nombre: "Artesanías", color: 0xFFC8A2C8),
    // Categoria(id: 3, nombre: "Textiles", color: 0xFF6FBF1F),
    // Categoria(id: 4, nombre: "Frutas y verduras", color: 0xFFF6F3F5),
  ];

  // READ
  static List<Categoria> all() => List.unmodifiable(_items);

  // CREATE
  static void crear({required String nombre, required int color}) {
    _items.add(
      Categoria(
        id: _siguienteId++,
        nombre: nombre,
        color: color,
      ),
    );
  }

  // UPDATE
  static void actualizar(Categoria categoriaEditada) {
    final index = _items.indexWhere((c) => c.id == categoriaEditada.id);
    if (index != -1) {
      _items[index] = categoriaEditada;
    }
  }

  // DELETE
  static void eliminar(int id) {
    if (id == 1) return; // Protege "Destacados"
    _items.removeWhere((c) => c.id == id);
  }
}