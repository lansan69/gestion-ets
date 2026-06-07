import 'package:dartz/dartz.dart';
import 'package:gestion_ets_escom/core/errors/failures.dart';
import 'package:gestion_ets_escom/features/admin/domain/entities/carrera.dart';
import 'package:gestion_ets_escom/features/admin/domain/repositories/admin_repository.dart';

class GetCarreras {
  final AdminRepository repository;

  GetCarreras(this.repository);

  Future<Either<Failure, List<Carrera>>> call() async {
    return await repository.getCarreras();
  }
}