

import 'package:gestion_ets_escom/features/admin/data/models/carrera_model.dart';
import 'package:gestion_ets_escom/features/admin/data/models/materia_model.dart';
import 'package:gestion_ets_escom/features/admin/data/models/profesor_model.dart';
import 'package:gestion_ets_escom/features/admin/data/models/salon_model.dart';
import 'package:gestion_ets_escom/features/user/data/models/examen_model.dart';

abstract class AdminRemoteDatasource {
  Future<ExamenModel> createExamen(Map<String, dynamic> data);
  Future<ExamenModel> updateExamen(int id, Map<String, dynamic> data);
  Future<void> deleteExamen(int id);

  Future<List<CarreraModel>> getCarreras();
  Future<List<MateriaModel>> getMaterias(int carreraId);
  Future<List<SalonModel>> getSalones();
  Future<List<ProfesorModel>> getProfesores();
}
