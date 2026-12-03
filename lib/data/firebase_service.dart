import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseService {
  final _db = FirebaseFirestore.instance;
  final _storage = FirebaseStorage.instance;
  final _auth = FirebaseAuth.instance;

  // RF-29: Listar señaléticas
  Stream<QuerySnapshot> getSenaleticasStream() {
    return _db.collection('senaleticas').where('activa', isEqualTo: true).snapshots();
  }

  // RF-33 / RF-43: Buscar señalética por código QR (ej: SIG-0001)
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

  // RF-30: Crear nueva señalética desde terreno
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

  // RF-31, RF-32, RF-34, RF-35, RF-37: Subir foto, guardar inspección y actualizar estado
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

    // 1. Subir fotografía a Firebase Storage con metadatos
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

    // 2. Transacción/Batch para guardar inspección y actualizar estadoActual de la señalética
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

  // RF-45: Historial de inspecciones ordenado de más reciente a más antigua
  Stream<QuerySnapshot> getHistorialStream(String senaleticaId) {
    return _db
        .collection('inspecciones')
        .where('senaleticaId', isEqualTo: senaleticaId)
        .orderBy('fechaHora', descending: true)
        .snapshots();
  }
}