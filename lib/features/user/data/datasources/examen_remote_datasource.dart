

import 'package:gestion_ets_escom/features/user/data/models/examen_model.dart';

abstract class ExamenRemoteDatasource {
  Future<List<ExamenModel>> getExamenes();

  Future<List<ExamenModel>> searchExamenes({
    required int carreraId,
    required int semestre,
    int? materiaId,
  });

  Future<ExamenModel> getExamenById(int id);
}
