import 'dart:convert';
import 'package:http/http.dart';
import 'package:web_gestion_tenis/models/partido_model.dart';


final String _ENDPOINT_BASE = "https://api-tenis-03vs.onrender.com/api/v1/Game/";

class PartidoService {

  Future<Partido?> getPartido(String id) async {
    Uri uri = Uri.parse('$_ENDPOINT_BASE$id');
    Response response = await get(uri);

    if (response.statusCode != 200) return null;
    
    final Map<String, dynamic> jsonMap = json.decode(response.body);

    print(jsonMap);
    return Partido.fromJson(jsonMap['data']);
  }

  Future<Partido?> getPrimerPartido() async {
    Partido? partido;
    Uri uri = Uri.parse('$_ENDPOINT_BASE');
    Response response = await get(uri);

    if (response.statusCode != 200) return null;
    
    final Map<String, dynamic> jsonMap = json.decode(response.body);
    
    print(jsonMap);
    return Partido.fromJson(jsonMap['data']);
  }
  
}