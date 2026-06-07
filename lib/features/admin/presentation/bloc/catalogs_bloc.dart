import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gestion_ets_escom/features/admin/domain/entities/carrera.dart';
import 'package:gestion_ets_escom/features/admin/domain/entities/profesor.dart';
import 'package:gestion_ets_escom/features/admin/domain/entities/salon.dart';

part 'catalogs_event.dart';
part 'catalogs_state.dart';

class CatalogsBloc extends Bloc<CatalogsEvent, CatalogsState> {
  CatalogsBloc() : super(const CatalogsInitial());
}
