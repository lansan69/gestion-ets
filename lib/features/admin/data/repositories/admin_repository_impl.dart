import 'package:dartz/dartz.dart';
import 'package:gestion_ets_escom/core/errors/failures.dart';
import 'package:gestion_ets_escom/features/admin/data/models/carrera_model.dart';
import 'package:gestion_ets_escom/features/admin/domain/entities/carrera.dart';
import 'package:gestion_ets_escom/features/admin/domain/entities/materia.dart';
import 'package:gestion_ets_escom/features/admin/domain/entities/profesor.dart';
import 'package:gestion_ets_escom/features/admin/domain/entities/salon.dart';
import 'package:gestion_ets_escom/features/admin/domain/repositories/admin_repository.dart';
import 'package:gestion_ets_escom/features/user/domain/entities/examen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AdminRepositoryImpl implements AdminRepository {
  final supabaseClient = Supabase.instance.client;

  AdminRepositoryImpl(SupabaseClient supabaseClient);

  AdminRepositoryImpl get adminRepository =>
      AdminRepositoryImpl(supabaseClient);

  @override
  Future<Either<Failure, Examen>> createExamen(Examen examen) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Examen>> updateExamen(Examen examen) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> deleteExamen(int id) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<Carrera>>> getCarreras() async {
    try {
      final response = await supabaseClient.from('carrera').select();

      final List<Carrera> carreras = response
          .map<Carrera>(
            // Mapeas a CarreraModel y lo conviertes a la entidad pura
            (json) => CarreraModel.fromJson(json).toEntity(),
          )
          .toList();

      return Right(carreras);
    } on PostgrestException catch (e) {
      print('Error Supabase: ${e.message}');
      return Left(ServerFailure(e.message));
    } catch (e, stacktrace) {
      print('Error exacto: $e'); // Revisa tu consola al recargar
      print('Stacktrace: $stacktrace');
      return Left(const ServerFailure('Ocurrió un error inesperado'));
    }
  }

  @override
  Future<Either<Failure, List<Materia>>> getMaterias(int carreraId) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<Salon>>> getSalones() {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<Profesor>>> getProfesores() {
    throw UnimplementedError();
  }
}
