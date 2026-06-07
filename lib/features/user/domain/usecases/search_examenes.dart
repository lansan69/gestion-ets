import 'package:dartz/dartz.dart';
import 'package:gestion_ets_escom/core/errors/failures.dart';
import 'package:gestion_ets_escom/features/user/domain/entities/examen.dart';
import 'package:gestion_ets_escom/features/user/domain/repositories/examen_repository.dart';

class SearchExamenes {
  final ExamenRepository repository;
  const SearchExamenes(this.repository);

  Future<Either<Failure, List<Examen>>> call({
    required int carreraId,
    required int semestre,
    int? materiaId,
  }) {
    throw UnimplementedError();
  }
}
