import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:web_gestion_tenis/Utils/utils.dart';
import 'package:web_gestion_tenis/models/jugador_model.dart';
import 'package:web_gestion_tenis/models/theme_config_model.dart';
import 'package:web_gestion_tenis/services/jugador_service.dart';
import 'package:web_gestion_tenis/services/theme_config_service.dart';

class JugadoresScreen extends StatefulWidget {
  
  JugadoresScreen({super.key});

  @override
  State<JugadoresScreen> createState() => _JugadoresScreenState();
}
class _JugadoresScreenState extends State<JugadoresScreen> {

  TemaConfig? tema;
  final ThemeConfigService temaService = ThemeConfigService();
  final JugadorService jugadorService = JugadorService();

  late List<Jugador?> jugadores;
  @override
  void initState() {
    super.initState();
    cargarDatos();
  }
  void cargarDatos() async {
    final jugadoresData = await jugadorService.getJugadores();
    final data = await temaService.getTema("menu");
    print(data);
    setState(() {
      jugadores = jugadoresData;
      tema = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: (tema == null) ? Colors.white : Color(Utils.parseHex(tema!.primaryColor)),
      body: (tema == null ) ? Center(child: CircularProgressIndicator())
      : Column(
        children: [
          FloatingActionButton(
            onPressed: (){
              context.go("/");
            },
            child: Icon(Icons.arrow_back),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: jugadores.length,
              itemBuilder: (context, index) {
                final jugador = jugadores[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: TextEditingController(text: jugador!.nombre),
                            decoration: const InputDecoration(labelText: 'Nombre'),
                            onChanged: (value) {
                              jugador.nombre = value;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: TextEditingController(text: jugador.nacionalidad),
                            decoration: const InputDecoration(labelText: 'Nacionalidad'),
                            onChanged: (value) {
                              jugador.nacionalidad = value;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: TextEditingController(text: jugador.foto),
                            decoration: const InputDecoration(labelText: 'foto'),
                            onChanged: (value) {
                              jugador.foto = value;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: (){
                            jugadorService.guardarCambios(jugador);
                          }, 
                          child: Icon(Icons.save),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}