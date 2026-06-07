import 'package:dartz/dartz.dart';
import 'package:gestion_ets_escom/core/errors/failures.dart';
import 'package:gestion_ets_escom/features/admin/domain/entities/carrera.dart';
import 'package:gestion_ets_escom/features/admin/domain/entities/materia.dart';
import 'package:gestion_ets_escom/features/admin/domain/entities/profesor.dart';
import 'package:gestion_ets_escom/features/admin/domain/entities/salon.dart';
import 'package:gestion_ets_escom/features/user/domain/entities/examen.dart';

abstract class AdminRepository {
  // Examen CRUD
  Future<Either<Failure, Examen>> createExamen(Examen examen);
  Future<Either<Failure, Examen>> updateExamen(Examen examen);
  Future<Either<Failure, void>> deleteExamen(int id);

  // Catalogs
  Future<Either<Failure, List<Carrera>>> getCarreras();
  Future<Either<Failure, List<Materia>>> getMaterias(int carreraId);
  Future<Either<Failure, List<Salon>>> getSalones();
  Future<Either<Failure, List<Profesor>>> getProfesores();
}
