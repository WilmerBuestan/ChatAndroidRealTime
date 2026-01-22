import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/service/firebase_service.dart';
import '../../domain/models/mensaje.dart';

// Provider del servicio (no cambia)
final firebaseServiceProvider = Provider<FirebaseService>(
      (ref) => FirebaseService(),
);

// Provider del stream de mensajes (este es el que falla)
final mensajesProvider = StreamProvider<List<Mensaje>>((ref) {
  final service = ref.read(firebaseServiceProvider);
  return service.getMensajes();
});

// Provider para el nombre del usuario (inicialmente vacío)
final usuarioNombreProvider = StateProvider<String>((ref) => '');