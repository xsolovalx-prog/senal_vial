import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

/// Servicio centralizado de acceso a datos en Firebase para **Señal Vial**.
///
/// Encapsula las operaciones sobre Cloud Firestore (`senaleticas` e
/// `inspecciones`), Firebase Storage (evidencia fotográfica) y el contexto del
/// técnico autenticado en Firebase Authentication.
class FirebaseService {
  final _db = FirebaseFirestore.instance;
  final _storage = FirebaseStorage.instance;
  final _auth = FirebaseAuth.instance;

  /// RF-29: Retorna un flujo en tiempo real con las señaléticas activas.
  Stream<QuerySnapshot> getSenaleticasStream() {
    return _db.collection('senaleticas').where('activa', isEqualTo: true).snapshots();
  }

  /// RF-33 / RF-43: Busca una señalética activa cuyo `codigoQR` coincida con [qrCode].
  ///
  /// Retorna `null` cuando el código no existe o no está activo (TC-06).
  Future<DocumentSnapshot?> getSenaleticaByQr(String qrCode) async {
    final cleanCode = qrCode.trim();
    final query = await _db
        .collection('senaleticas')
        .where('codigoQR', isEqualTo: cleanCode)
        .where('activa', isEqualTo: true)
        .limit(1)
        .get();
    if (query.docs.isEmpty) return null;
    return query.docs.first;
  }

  /// RF-30: Registra una nueva señalética validando que el [codigoQR] no esté duplicado.
  ///
  /// Utiliza el mismo valor limpio de `codigoQR` como ID de documento para
  /// mantener identificadores estables y evitar datos personales en el QR.
  Future<void> crearSenaletica({
    required String codigoQR,
    required String nombre,
    required String descripcion,
    required String ubicacionTexto,
    required String estadoInicial,
  }) async {
    final existing = await getSenaleticaByQr(codigoQR);
    if (existing != null) {
      throw Exception('Ya existe una señalética activa con el código $codigoQR.');
    }

    final docRef = _db.collection('senaleticas').doc(codigoQR.trim());
    await docRef.set({
      'id': codigoQR.trim(),
      'codigoQR': codigoQR.trim(),
      'nombre': nombre.trim(),
      'descripcion': descripcion.trim(),
      'ubicacionTexto': ubicacionTexto.trim(),
      'estadoActual': estadoInicial,
      'fechaInstalacion': FieldValue.serverTimestamp(),
      'activa': true,
    });
  }

  /// RF-31, RF-32, RF-34, RF-35 y RF-37: Sube la fotografía a Storage, crea la
  /// inspección y actualiza el `estadoActual` de la señalética de forma atómica.
  ///
  /// Lanza excepción si no hay sesión activa o si falla la carga/escritura,
  /// evitando informar falsos éxitos ante errores de red (TC-11).
  Future<void> registrarInspeccion({
    required String senaleticaId,
    required String estadoConservacion,
    required String observacion,
    required String recomendacion,
    required File fotoFile,
  }) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception('Sesión expirada. Vuelve a iniciar sesión.');

    final inspeccionRef = _db.collection('inspecciones').doc();
    final storagePath = 'inspecciones/$senaleticaId/${inspeccionRef.id}.jpg';

    // 1. Subir fotografía a Firebase Storage con metadatos de trazabilidad.
    final ref = _storage.ref().child(storagePath);
    await ref.putFile(
      fotoFile,
      SettableMetadata(
        contentType: 'image/jpeg',
        customMetadata: {
          'senaleticaId': senaleticaId,
          'tecnicoUid': user.uid,
        },
      ),
    );
    final fotoUrl = await ref.getDownloadURL();

    // 2. Escritura en lote (batch) para garantizar consistencia entre inspección y activo.
    final batch = _db.batch();

    batch.set(inspeccionRef, {
      'id': inspeccionRef.id,
      'senaleticaId': senaleticaId,
      'tecnicoUid': user.uid,
      'tecnicoEmail': user.email ?? '',
      'fechaHora': FieldValue.serverTimestamp(),
      'estadoConservacion': estadoConservacion,
      'observacion': observacion.trim(),
      'recomendacion': recomendacion.trim(),
      'fotoPath': storagePath,
      'fotoUrl': fotoUrl,
    });

    final senaleticaRef = _db.collection('senaleticas').doc(senaleticaId);
    batch.update(senaleticaRef, {'estadoActual': estadoConservacion});

    await batch.commit();
  }

  /// RF-45: Obtiene el historial de inspecciones de [senaleticaId] ordenado
  /// de la más reciente a la más antigua (requiere índice compuesto si aplica).
  Stream<QuerySnapshot> getHistorialStream(String senaleticaId) {
    return _db
        .collection('inspecciones')
        .where('senaleticaId', isEqualTo: senaleticaId)
        .orderBy('fechaHora', descending: true)
        .snapshots();
  }
}