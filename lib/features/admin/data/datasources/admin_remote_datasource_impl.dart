import 'package:gestion_ets_escom/features/admin/data/datasources/admin_remote_datasource.dart';
import 'package:gestion_ets_escom/features/admin/data/models/carrera_model.dart';
import 'package:gestion_ets_escom/features/admin/data/models/materia_model.dart';
import 'package:gestion_ets_escom/features/admin/data/models/profesor_model.dart';
import 'package:gestion_ets_escom/features/admin/data/models/salon_model.dart';
import 'package:gestion_ets_escom/features/user/data/models/examen_model.dart';

class AdminRemoteDatasourceImpl implements AdminRemoteDatasource {
  @override
  Future<ExamenModel> createExamen(Map<String, dynamic> data) {
    throw UnimplementedError();
  }

  @override
  Future<ExamenModel> updateExamen(int id, Map<String, dynamic> data) {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteExamen(int id) {
    throw UnimplementedError();
  }

  @override
  Future<List<CarreraModel>> getCarreras() {
    throw UnimplementedError();
  }

  @override
  Future<List<MateriaModel>> getMaterias(int carreraId) {
    throw UnimplementedError();
  }

  @override
  Future<List<SalonModel>> getSalones() {
    throw UnimplementedError();
  }

  @override
  Future<List<ProfesorModel>> getProfesores() {
    throw UnimplementedError();
  }
}
