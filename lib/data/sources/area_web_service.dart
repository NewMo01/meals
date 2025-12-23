import 'package:dio/dio.dart';
import '../../presentation/general.dart';

abstract class AreaService {
  AreaService({required Dio dio}) : _dio = dio;
  final Dio _dio;

  Future<Response> fetchAreas();
}

class AreaServiceImpl extends AreaService {
  AreaServiceImpl({required super.dio});

  @override
  Future<Response> fetchAreas() {
    return _dio.get(AppApies.areasList);
  }
}
