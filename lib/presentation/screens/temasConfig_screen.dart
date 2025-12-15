import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:web_gestion_tenis/Utils/utils.dart';
import 'package:web_gestion_tenis/models/theme_config_model.dart';
import 'package:web_gestion_tenis/services/theme_config_service.dart';
import 'package:go_router/go_router.dart';

class TemasConfigScreen extends StatefulWidget {
  const TemasConfigScreen({super.key});

  @override
  State<TemasConfigScreen> createState() => _temasConfigScreenState();
}

class _temasConfigScreenState extends State<TemasConfigScreen> {
  final ThemeConfigService temaService = ThemeConfigService();
  TemaConfig? tema;
  TemaConfig? tema2;
  TemaConfig? tema3;

  @override
  void initState() {
    super.initState();
    cargarTema();
  }
  void cargarTema() async {
    final data = await temaService.getTema("menu");
    final data2 = await temaService.getTema("Marcador");
    setState(() {
      tema = data;
      tema2 = data2;

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor:
        (tema == null || tema2 == null) ? Colors.white : Color(Utils.parseHex(tema!.primaryColor)),
    body: (tema == null && tema2 == null )
      ? Center(child: CircularProgressIndicator())
      : Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            alignment: Alignment.center,
            width: MediaQuery.of(context).size.width /2,
            height: 60,
            decoration: BoxDecoration(
              color: Color(Utils.parseHex(tema!.buttonColor)),
              borderRadius: BorderRadius.all(Radius.circular(tema!.borderRadius.toDouble())),
            ),
            child: Text('Menu de modificación', 
            style: GoogleFonts.getFont(
              tema!.fontFamily,
              fontSize: 26
            ),)
          ),
          _temaEditor(context, 'Tema menú', tema!),
          SizedBox(height: 30, width: MediaQuery.of(context).size.width /2,),
          _temaEditor(context, 'Tema marcador', tema2!),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: (){
                  temaService.updateTema("Marcador", tema2!);
                  temaService.updateTema("menu", tema!);
                  context.go("/");
                }, 
                child: Icon(Icons.save),
              ),
              SizedBox(width: 15,),
              ElevatedButton(
                onPressed: (){
                  context.go("/");
                }, 
                child: Icon(Icons.arrow_back),
              ),
            ],
          )
        ],
      ),
    );
  }
}

Widget _temaEditor(
  BuildContext context,
  String titulo,
  TemaConfig temaEditado,
) {
  final double width = MediaQuery.of(context).size.width * 0.5;

  return Center(
    child: SizedBox(
      width: width,
      child: Card(
        margin: const EdgeInsets.all(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              TextFormField(
                initialValue: temaEditado.primaryColor,
                decoration:
                    const InputDecoration(labelText: 'Color principal'),
                onChanged: (value) => temaEditado.primaryColor = value,
              ),

              TextFormField(
                initialValue: temaEditado.neonColor,
                decoration:
                    const InputDecoration(labelText: 'Color neón'),
                onChanged: (value) => temaEditado.neonColor = value,
              ),

              TextFormField(
                initialValue: temaEditado.fontFamily,
                decoration:
                    const InputDecoration(labelText: 'Fuente'),
                onChanged: (value) => temaEditado.fontFamily = value,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}