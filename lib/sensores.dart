import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:path/path.dart' show join;
import 'package:path_provider/path_provider.dart';

class SensoresProductor {
  static final ImagePicker _picker = ImagePicker();

  static Future<XFile?> seleccionarFoto(ImageSource origen) async {
    return _picker.pickImage(
      source: origen,
      imageQuality: 80,
      maxWidth: 1280,
    );
  }

  static Future<String> guardarFoto(XFile archivo) async {
    final Directory dir = await getApplicationDocumentsDirectory();
    final String nombre =
        'producto_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final String ruta = join(dir.path, nombre);
    await File(archivo.path).copy(ruta);
    return ruta;
  }

  static Future<Position> obtenerUbicacionActual() async {
    final servicioActivo = await Geolocator.isLocationServiceEnabled();
    if (!servicioActivo) {
      throw Exception('El GPS del dispositivo está desactivado.');
    }

    var permiso = await Geolocator.checkPermission();
    if (permiso == LocationPermission.denied) {
      permiso = await Geolocator.requestPermission();
    }

    if (permiso == LocationPermission.denied) {
      throw Exception('Permiso de ubicación denegado.');
    }

    if (permiso == LocationPermission.deniedForever) {
      throw Exception(
        'Permiso de ubicación denegado permanentemente. Actívalo en ajustes.',
      );
    }

    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
  }
}