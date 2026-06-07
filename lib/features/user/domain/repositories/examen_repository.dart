import 'package:dartz/dartz.dart';
import 'package:gestion_ets_escom/core/errors/failures.dart';
import 'package:gestion_ets_escom/features/user/domain/entities/examen.dart';

abstract class ExamenRepository {
  Future<Either<Failure, List<Examen>>> getExamenes();

  Future<Either<Failure, List<Examen>>> searchExamenes({
    required int carreraId,
    required int semestre,
    int? materiaId,
  });

  Future<Either<Failure, Examen>> getExamenById(int id);
}
