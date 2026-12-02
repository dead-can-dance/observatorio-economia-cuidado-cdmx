import 'package:flutter/material.dart';

import '../modelos.dart';
import '../sesion.dart';
import '../tema.dart';
import '../widgets.dart';
import 'aviso.dart';

class PantallaAcceso extends StatefulWidget {
  final Sesion sesion;
  final bool registroInicial;
  final String perfilInicial;
  final VoidCallback alVolver;
  const PantallaAcceso({
    super.key,
    required this.sesion,
    required this.registroInicial,
    required this.perfilInicial,
    required this.alVolver,
  });

  @override
  State<PantallaAcceso> createState() => _PantallaAccesoState();
}

class _PantallaAccesoState extends State<PantallaAcceso> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _nombre = TextEditingController();
  final _desplazAviso = ScrollController();
  late bool _registro = widget.registroInicial;
  late final String _perfil = widget.perfilInicial;
  String? _zona;
  bool _acepto = false;
  bool _ocupado = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _nombre.dispose();
    _desplazAviso.dispose();
    super.dispose();
  }

  Future<void> _avisoPrivacidad() =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const PantallaAviso()));

  Future<void> _enviar() async {
    setState(() {
      _error = null;
      _ocupado = true;
    });
    try {
      if (_registro) {
        if (_nombre.text.trim().isEmpty) throw 'Escribe tu nombre.';
        if (!_acepto) throw 'Debes aceptar el aviso de privacidad.';
        await widget.sesion.registrar(
          email: _email.text.trim(),
          password: _password.text,
          nombre: _nombre.text.trim(),
          perfil: _perfil,
          ageb: _zona,
        );
      } else {
        await widget.sesion.entrar(_email.text.trim(), _password.text);
      }
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Column(children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: degradadoMarca,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Encabezado(alVolver: widget.alVolver, claro: true),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(_registro ? 'Crea tu cuenta' : 'Bienvenida de vuelta',
                        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Colors.white)),
                    const SizedBox(height: 4),
                    Text(_registro ? 'Perfil: ${perfiles[_perfil]}' : 'Entra para ver tus coincidencias',
                        style: const TextStyle(fontSize: 15, color: Colors.white70)),
                  ]),
                ),
              ]),
            ),
          ),
          Expanded(
            child: ListView(padding: const EdgeInsets.fromLTRB(24, 22, 24, 24), children: [
              if (_registro) ...[
                TextField(
                    controller: _nombre,
                    decoration: const InputDecoration(labelText: 'Nombre', prefixIcon: Icon(Icons.person_rounded))),
                const SizedBox(height: 12),
              ],
              TextField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Correo electrónico', prefixIcon: Icon(Icons.mail_rounded))),
              const SizedBox(height: 12),
              TextField(
                  controller: _password,
                  obscureText: true,
                  decoration: InputDecoration(
                      labelText: 'Contraseña',
                      prefixIcon: const Icon(Icons.lock_rounded),
                      helperText: _registro ? 'Mínimo 8 caracteres' : null)),
              if (_registro) ...[
                const EtiquetaCampo('Zona'),
                SeleccionZona(valor: _zona, alCambiar: (v) => setState(() => _zona = v)),
                const SizedBox(height: 8),
                Container(
                  margin: const EdgeInsets.only(top: 4, bottom: 6),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colores.menta,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colores.borde),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Aviso de privacidad',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Colores.verdeProfundo)),
                    const SizedBox(height: 6),
                    SizedBox(
                      height: 170,
                      child: Scrollbar(
                        controller: _desplazAviso,
                        thumbVisibility: true,
                        child: SingleChildScrollView(
                          controller: _desplazAviso,
                          padding: const EdgeInsets.only(right: 12),
                          child: const ContenidoAviso(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    GestureDetector(
                        onTap: _avisoPrivacidad,
                        child: const Text('Leer aviso completo',
                            style: TextStyle(color: Colores.verde, fontWeight: FontWeight.w700))),
                  ]),
                ),
                CheckboxListTile(
                  value: _acepto,
                  onChanged: (v) => setState(() => _acepto = v ?? false),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text('Acepto el aviso de privacidad', style: TextStyle(fontSize: 14)),
                ),
              ],
              const SizedBox(height: 14),
              MensajeError(_error),
              BotonPrincipal(
                texto: _ocupado ? 'Un momento…' : (_registro ? 'Crear cuenta' : 'Entrar'),
                icono: Icons.arrow_forward_rounded,
                alPresionar: _ocupado ? null : _enviar,
              ),
              const SizedBox(height: 8),
              Center(
                child: TextButton(
                  onPressed: () => setState(() {
                    _registro = !_registro;
                    _error = null;
                  }),
                  child: Text(_registro ? 'Ya tengo cuenta' : 'Crear una cuenta'),
                ),
              ),
            ]),
          ),
        ]),
      );
}
