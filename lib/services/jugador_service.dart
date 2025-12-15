import 'dart:convert';
import 'package:http/http.dart';
import 'package:web_gestion_tenis/models/jugador_model.dart';



final String _ENDPOINT_BASE = "https://api-tenis-03vs.onrender.com/api/v1/Jugadores/";

class JugadorService {

  Future<Jugador?> getJugador(String id) async {
    Uri uri = Uri.parse('$_ENDPOINT_BASE$id');
    Response response = await get(uri);

    if (response.statusCode != 200) return null;
    
    final Map<String, dynamic> jsonMap = json.decode(response.body);

    print(jsonMap);
    return Jugador.fromJson(jsonMap['data']);
  }

  Future<List<Jugador>> getJugadores() async {
    List<Jugador> jugadores = [];
    Uri uri = Uri.parse(_ENDPOINT_BASE);
    Response response = await get(uri);

    if (response.statusCode != 200) return [];

    final Map<String, dynamic> decoded = json.decode(response.body);

    final List<dynamic>? dataList = decoded["data"] as List<dynamic>?;

    if (dataList == null) return [];

    for (var item in dataList) {
      jugadores.add(Jugador.fromJson(item));
    }

    return jugadores;
  }

  Future<bool> guardarCambios(Jugador jugador) async {
    print(jugador.idJugador);
    Uri uri = Uri.parse('${_ENDPOINT_BASE}${jugador.idJugador}');

    Response response = await patch(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'nombre': jugador.nombre,
        'nacionalidad': jugador.nacionalidad,
        'foto': jugador.foto,
      }));
      
      if (response.statusCode == 200) {
        print('Jugador actualizado correctamente');
        return true;
      } else {
        print('Error al actualizar jugador: ${response.statusCode}');
        print('Detalle: ${response.body}');
        return false;
      }
  }

  
}