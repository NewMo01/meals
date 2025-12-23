import 'package:dartz/dartz.dart';
import '../sources/area_web_service.dart';
import '../../presentation/general.dart';

abstract class AreaRepo {
  AreaRepo({required AreaService service}) : _areaService = service;
  final AreaService _areaService;

  Future<Either<AppErrors, List<String>>> getAreas();
}

final class AreaRepoImpl extends AreaRepo {
  AreaRepoImpl({required super.service});

  @override
  Future<Either<AppErrors, List<String>>> getAreas() async {
    try {
      final List<String> areas = [];
      final res = await _areaService.fetchAreas();
      
      for (Map<String,dynamic> area in res.data['meals']) {
        areas.add(area['strArea']);
      }
      return Right(areas);
    } catch (e) {
      return Left(AppErrors(e.toString()));
    }
  }
}
