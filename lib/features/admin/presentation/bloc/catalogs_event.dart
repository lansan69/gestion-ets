part of 'catalogs_bloc.dart';

abstract class CatalogsEvent extends Equatable {
  const CatalogsEvent();

  @override
  List<Object?> get props => [];
}

class LoadCarreras extends CatalogsEvent {
  const LoadCarreras();
}

class LoadSalones extends CatalogsEvent {
  const LoadSalones();
}

class LoadProfesores extends CatalogsEvent {
  const LoadProfesores();
}
