

import 'package:gestion_ets_escom/features/user/data/datasources/examen_remote_datasource.dart';
import 'package:gestion_ets_escom/features/user/data/models/examen_model.dart';

class ExamenRemoteDatasourceImpl implements ExamenRemoteDatasource {
  @override
  Future<List<ExamenModel>> getExamenes() {
    throw UnimplementedError();
  }

  @override
  Future<List<ExamenModel>> searchExamenes({
    required int carreraId,
    required int semestre,
    int? materiaId,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<ExamenModel> getExamenById(int id) {
    throw UnimplementedError();
  }
}
