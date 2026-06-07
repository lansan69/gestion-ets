import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gestion_ets_escom/features/user/domain/entities/examen.dart';


part 'admin_examen_event.dart';
part 'admin_examen_state.dart';

class AdminExamenBloc extends Bloc<AdminExamenEvent, AdminExamenState> {
  AdminExamenBloc() : super(const AdminExamenInitial());
}
