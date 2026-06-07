part of 'catalogs_bloc.dart';

abstract class CatalogsState extends Equatable {
  const CatalogsState();

  @override
  List<Object?> get props => [];
}

class CatalogsInitial extends CatalogsState {
  const CatalogsInitial();
}

class CatalogsLoading extends CatalogsState {
  const CatalogsLoading();
}

class CatalogsLoaded extends CatalogsState {
  final List<Carrera> carreras;
  final List<Salon> salones;
  final List<Profesor> profesores;

  const CatalogsLoaded({
    required this.carreras,
    required this.salones,
    required this.profesores,
  });

  @override
  List<Object?> get props => [carreras, salones, profesores];
}

class CatalogsError extends CatalogsState {
  final String message;
  const CatalogsError(this.message);

  @override
  List<Object?> get props => [message];
}
