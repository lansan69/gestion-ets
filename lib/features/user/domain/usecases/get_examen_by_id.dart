import 'package:dartz/dartz.dart';
import 'package:gestion_ets_escom/core/errors/failures.dart';
import 'package:gestion_ets_escom/features/user/domain/entities/examen.dart';
import 'package:gestion_ets_escom/features/user/domain/repositories/examen_repository.dart';

class GetExamenById {
  final ExamenRepository repository;
  const GetExamenById(this.repository);

  Future<Either<Failure, Examen>> call(int id) {
    throw UnimplementedError();
  }
}
