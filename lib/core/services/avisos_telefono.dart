import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'package:renti/core/constants/app_constants.dart';
import 'package:renti/models/app_notification.dart';

/// Escucha los avisos de la persona en Firestore y los muestra en la barra de
/// notificaciones de Android. Funciona mientras la app sigue abierta (en
/// pantalla o en segundo plano); con la app cerrada haría falta un servidor.
class AvisosTelefono {
  AvisosTelefono._();
  static final AvisosTelefono instance = AvisosTelefono._();

  static const _canal = MethodChannel('renti/avisos');

  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _escucha;

  /// Con quién está abierto el chat, para no avisar de lo que ya se ve.
  String? chatAbierto;

  bool get _esAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<void> escuchar(
    String uid,
    void Function(List<AppNotification>) alCambiar,
  ) async {
    await detener();
    unawaited(_llamar('pedirPermiso'));

    final vistos = <String>{};
    var listo = false; // true tras la primera respuesta del servidor
    _escucha = FirebaseFirestore.instance
        .collection(Coleccion.notificaciones)
        .where('usuarioId', isEqualTo: uid)
        .snapshots(includeMetadataChanges: true)
        .listen((snap) {
      final lista = snap.docs
          .map((d) => AppNotification.fromMap(d.data(), id: d.id))
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

      for (final n in lista) {
        final esNuevo = vistos.add(n.id);
        // Lo que ya existía al entrar no se vuelve a anunciar.
        if (!listo || !esNuevo || n.read) continue;
        if (n.type == 'mensaje' && n.originId == chatAbierto) continue;
        unawaited(_llamar('mostrar', {
          'id': n.id.hashCode & 0x7fffffff,
          'titulo': n.title,
          'mensaje': n.message,
        }));
      }
      if (!snap.metadata.isFromCache) listo = true;
      alCambiar(lista);
    }, onError: (_) {
      // Sin permiso o sin red: la lista se sigue cargando como antes.
    });
  }

  Future<void> detener() async {
    await _escucha?.cancel();
    _escucha = null;
    chatAbierto = null;
  }

  Future<void> _llamar(String metodo, [Map<String, Object>? datos]) async {
    if (!_esAndroid) return;
    try {
      await _canal.invokeMethod<void>(metodo, datos);
    } catch (_) {
      // Un aviso que no se puede mostrar no debe afectar a la app.
    }
  }
}
