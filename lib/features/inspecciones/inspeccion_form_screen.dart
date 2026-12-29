import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/firebase_service.dart';

/// Formulario de registro de inspección técnica con fotografía real
/// (RF-31, RF-32, RF-34, RF-35 y RF-37).
///
/// Exige estado controlado (`Bueno`, `Regular` o `Malo`), observación técnica
/// y fotografía capturada desde la cámara del dispositivo antes de subir la
/// evidencia a Storage y registrar la inspección en Firestore.
class InspeccionFormScreen extends StatefulWidget {
  /// Identificador único de la señalética inspeccionada (ej. `SIG-0001`).
  final String senaleticaId;

  /// Estado actual del activo usado como selección inicial del formulario.
  final String estadoActual;

  const InspeccionFormScreen({
    super.key,
    required this.senaleticaId,
    required this.estadoActual,
  });

  @override
  State<InspeccionFormScreen> createState() => _InspeccionFormScreenState();
}

class _InspeccionFormScreenState extends State<InspeccionFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _obsCtrl = TextEditingController();
  final _recCtrl = TextEditingController();
  final _service = FirebaseService();
  final _picker = ImagePicker();

  late String _estadoSeleccionado;
  File? _fotoCapturada;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _estadoSeleccionado = ['Bueno', 'Regular', 'Malo'].contains(widget.estadoActual)
        ? widget.estadoActual
        : 'Bueno';
  }

  /// Abre la cámara real del dispositivo para capturar la foto de respaldo (TC-08).
  Future<void> _tomarFoto() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera, // Cámara real obligatoria
        imageQuality: 75,
        maxWidth: 1280,
      );
      if (photo != null) {
        setState(() => _fotoCapturada = File(photo.path));
      }
    } on PlatformException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo acceder a la cámara: ${e.message}')),
      );
    }
  }

  /// Valida campos y fotografía obligatoria, y guarda la inspección evitando doble envío.
  Future<void> _guardarInspeccion() async {
    if (!_formKey.currentState!.validate()) return;
    if (_fotoCapturada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Debes capturar una fotografía de respaldo.')),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      await _service.registrarInspeccion(
        senaleticaId: widget.senaleticaId,
        estadoConservacion: _estadoSeleccionado,
        observacion: _obsCtrl.text,
        recomendacion: _recCtrl.text,
        fotoFile: _fotoCapturada!,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Inspección registrada con éxito.'), backgroundColor: Colors.green),
      );
      Navigator.pop(context);
    } catch (e) {
      // TC-11: Fallo de red o carga sin falso éxito
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al guardar inspección. Verifica tu conexión: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Inspección: ${widget.senaleticaId}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // RF-35: Estado controlado
              DropdownButtonFormField<String>(
                value: _estadoSeleccionado,
                decoration: const InputDecoration(labelText: 'Estado de conservación *'),
                items: ['Bueno', 'Regular', 'Malo']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => _estadoSeleccionado = val!),
              ),
              const SizedBox(height: 16),
              // RF-37: Observaciones y recomendaciones
              TextFormField(
                controller: _obsCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Observación técnica *'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _recCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Recomendación (opcional)'),
              ),
              const SizedBox(height: 20),
              // RF-31 / RF-32: Vista previa de fotografía
              Container(
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                child: _fotoCapturada != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.file(_fotoCapturada!, fit: BoxFit.cover),
                      )
                    : const Center(child: Text('Sin fotografía capturada')),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _isSaving ? null : _tomarFoto,
                icon: const Icon(Icons.camera_alt),
                label: Text(_fotoCapturada == null ? 'Tomar fotografía' : 'Volver a tomar foto'),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isSaving ? null : _guardarInspeccion,
                child: _isSaving
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('GUARDAR INSPECCIÓN'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}