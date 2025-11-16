import 'package:dio/dio.dart';
import 'agenda.dart';

class AgendaService {
  // Ganti baseUrl sesuai kebutuhan
  // Emulator Android = 10.0.2.2
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://127.0.0.1:8000/api',
      connectTimeout: Duration(seconds: 5),
      receiveTimeout: Duration(seconds: 5),
    ),
  );

  Future<List<Agenda>> getAll() async {
    final response = await _dio.get('/agenda');
    List data = response.data;
    return data.map((e) => Agenda.fromJson(e)).toList();
  }

  Future<Agenda> create(Agenda agenda) async {
    final response = await _dio.post('/agenda', data: agenda.toJson());
    return Agenda.fromJson(response.data);
  }

  Future<Agenda> update(int id, Agenda agenda) async {
    final response = await _dio.put('/agenda/$id', data: agenda.toJson());
    return Agenda.fromJson(response.data);
  }

  Future<void> delete(int id) async {
    await _dio.delete('/agenda/$id');
  }
}
