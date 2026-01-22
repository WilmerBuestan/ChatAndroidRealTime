import 'package:firebase_database/firebase_database.dart';
import '../../domain/models/mensaje.dart';

class FirebaseService {
  final DatabaseReference _ref = FirebaseDatabase.instance.ref('chat/general');

  void enviarMensaje(Mensaje mensaje) {
    _ref.push().set(mensaje.toJson());
  }

  Stream<List<Mensaje>> getMensajes() {
    return _ref.onValue.map((event) {
      final data = event.snapshot.value;

      if (data == null || data is! Map) {
        return <Mensaje>[];
      }

      final mensajes = <Mensaje>[];

      (data as Map).forEach((key, value) {
        if (value is Map) {
          mensajes.add(Mensaje.fromJson(Map<String, dynamic>.from(value)));
        }
      });

      mensajes.sort((a, b) => a.timestamp.compareTo(b.timestamp));
      return mensajes;
    });
  }
}