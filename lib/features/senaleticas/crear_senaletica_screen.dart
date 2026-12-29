import 'package:flutter/material.dart';
import '../../data/firebase_service.dart';
import '../qr_generator/qr_generator_screen.dart';

/// Formulario validado para registrar nuevas señaléticas desde terreno (RF-30).
///
/// Valida campos obligatorios, impide códigos QR duplicados y deshabilita el
/// botón de guardado durante el envío para evitar registros repetidos.
class CrearSenaleticaScreen extends StatefulWidget {
  const CrearSenaleticaScreen({super.key});

  @override
  State<CrearSenaleticaScreen> createState() => _CrearSenaleticaScreenState();
}

class _CrearSenaleticaScreenState extends State<CrearSenaleticaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _qrCtrl = TextEditingController();
  final _nombreCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _ubicCtrl = TextEditingController();
  final _service = FirebaseService();
  String _estado = 'Bueno';
  bool _isSaving = false;

  @override
  void dispose() {
    _qrCtrl.dispose();
    _nombreCtrl.dispose();
    _descCtrl.dispose();
    _ubicCtrl.dispose();
    super.dispose();
  }

  /// Valida el formulario, persiste la señalética y muestra su QR generado (RF-30 / RF-41).
  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    try {
      final codigo = _qrCtrl.text.trim();
      final nombre = _nombreCtrl.text.trim();
      final ubicacion = _ubicCtrl.text.trim();

      await _service.crearSenaletica(
        codigoQR: codigo,
        nombre: nombre,
        descripcion: _descCtrl.text,
        ubicacionTexto: ubicacion,
        estadoInicial: _estado,
      );
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => QrGeneratorScreen(
            codigoQR: codigo,
            nombre: nombre,
            ubicacionTexto: ubicacion,
            estadoActual: _estado,
            mostrarBannerCreada: true,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nueva Señalética')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _qrCtrl,
                decoration: const InputDecoration(labelText: 'Código / ID QR (ej: SIG-0001) *'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _nombreCtrl,
                decoration: const InputDecoration(labelText: 'Nombre o tipo (ej: Disco Pare) *'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _ubicCtrl,
                decoration: const InputDecoration(labelText: 'Ubicación / referencia *'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _descCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Descripción técnica'),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: _estado,
                decoration: const InputDecoration(labelText: 'Estado inicial'),
                items: ['Bueno', 'Regular', 'Malo']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _estado = v!),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isSaving ? null : _guardar,
                child: _isSaving ? const CircularProgressIndicator() : const Text('GUARDAR SEÑALÉTICA'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}