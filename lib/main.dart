import 'package:flutter/material.dart';
import 'package:proyecto_dam/estilo.dart';
import 'package:proyecto_dam/modelo/categoria.dart';
import 'package:proyecto_dam/modelo/sesion.dart';
import 'package:proyecto_dam/vista/appbar.dart';
import 'package:proyecto_dam/vista/view_acerca_de.dart';
import 'package:proyecto_dam/vista/view_categoria.dart';
import 'package:proyecto_dam/vista/view_login.dart';
import 'package:proyecto_dam/vista/view_productores.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'La Mercadita',
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(title: 'La Mercadita'),
        '/acerca': (context) => const ViewAcercaDe(),
        '/login': (context) => const ViewLogin(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Categoria> get _categorias {
    if (Sesion.esProductor) {
      return [
        Categoria(id: 1, nombre: "Productos", color: 0xFFF2AE2E),
        Categoria(id: 2, nombre: "Productor", color: 0xFFF2AE2E),
        Categoria(id: 3, nombre: "Categorías", color: 0xFFF2AE2E),
      ];
    }
    return Categoria.all();
  }

  List<Widget> _construirVistas(List<Categoria> lista) {
    if (Sesion.esProductor) {
      return [
        ViewCategoria(
          c: Categoria(id: 1, nombre: "Productos", color: 0xFFF2AE2E),
        ),
        const ViewProductores(),
        ViewCategoria(
          c: Categoria(id: 3, nombre: "Categorías", color: 0xFFF2AE2E),
        ),
      ];
    }
    return lista.map((c) => ViewCategoria(c: c)).toList();
  }

  IconData _iconoCategoria(String nombre) {
    switch (nombre.toLowerCase()) {
      case 'destacado':
      case 'destacados':
        return Icons.star;
      case 'productos':
        return Icons.storefront;
      case 'productor':
      case 'productores':
        return Icons.person;
      case 'categorías':
      case 'categorias':
        return Icons.grid_view;
      default:
        return Icons.label;
    }
  }

  @override
  Widget build(BuildContext context) {
    final lista = _categorias;

    return DefaultTabController(
      key: ValueKey(Sesion.esProductor),
      length: lista.length,
      child: Scaffold(
        backgroundColor: Estilo.colorMarronRojizo,
        appBar: appbar(context, widget.title),
        drawer: _drawer(),
        body: TabBarView(children: _construirVistas(lista)),
        bottomNavigationBar: Material(
          color: Estilo.colorMarronRojizo,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
            child: TabBar(
              isScrollable: !Sesion.esProductor,
              tabAlignment: Sesion.esProductor
                  ? TabAlignment.fill
                  : TabAlignment.start,
              indicatorColor: Estilo.colorAmarilloMostaza,
              indicatorSize: TabBarIndicatorSize.label,
              indicatorPadding: const EdgeInsets.symmetric(horizontal: 4.0),
              dividerColor: Colors.transparent,
              tabs: lista.map((c) {
                final color = Estilo.colorCategoria(c.id);
                return Tab(
                  icon: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Icon(_iconoCategoria(c.nombre), color: color),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      c.nombre,
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }

  Drawer _drawer() {
    return Drawer(
      backgroundColor: Estilo.colorBlancoSuave,
      child: Column(
        children: [
          DrawerHeader(
            child: ListTile(
              leading: SizedBox(
                width: 40,
                height: 40,
                child: Image.asset('assets/icon.png', fit: BoxFit.contain),
              ),
              title: Text(
                Sesion.esProductor
                    ? "Productor: ${Sesion.usuarioActual}"
                    : "Visualizador",
                style: Estilo.textoNormal.copyWith(
                  color: Estilo.colorMarronRojizo,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('Acerca de'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/acerca');
            },
          ),
          ListTile(
            leading: Icon(Sesion.esProductor ? Icons.logout : Icons.person),
            title: Text(
              Sesion.esProductor ? 'Cerrar sesión' : 'Login productor',
            ),
            onTap: () async {
              Navigator.pop(context);
              if (Sesion.esProductor) {
                setState(() => Sesion.cerrarSesion());
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sesión cerrada')),
                );
              } else {
                await Navigator.pushNamed(context, '/login');
                if (!mounted) return;
                setState(() {});
              }
            },
          ),
        ],
      ),
    );
  }
}
