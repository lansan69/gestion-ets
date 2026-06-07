import 'package:dartz/dartz.dart';
import 'package:gestion_ets_escom/core/errors/failures.dart';
import 'package:gestion_ets_escom/features/user/domain/entities/examen.dart';
import 'package:gestion_ets_escom/features/user/domain/repositories/examen_repository.dart';

class GetExamenes {
  final ExamenRepository repository;
  const GetExamenes(this.repository);

  Future<Either<Failure, List<Examen>>> call() {
    throw UnimplementedError();
  }
}
