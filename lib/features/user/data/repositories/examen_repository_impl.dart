import 'package:dartz/dartz.dart';
import 'package:gestion_ets_escom/core/errors/failures.dart';
import 'package:gestion_ets_escom/features/user/domain/entities/examen.dart';
import 'package:gestion_ets_escom/features/user/domain/repositories/examen_repository.dart';


class ExamenRepositoryImpl implements ExamenRepository {
  @override
  Future<Either<Failure, List<Examen>>> getExamenes() {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<Examen>>> searchExamenes({
    required int carreraId,
    required int semestre,
    int? materiaId,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Examen>> getExamenById(int id) {
    throw UnimplementedError();
  }
}
