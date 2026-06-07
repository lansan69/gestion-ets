part of 'admin_examen_bloc.dart';

abstract class AdminExamenEvent extends Equatable {
  const AdminExamenEvent();

  @override
  List<Object?> get props => [];
}

class AdminCreateExamen extends AdminExamenEvent {
  final Examen examen;
  const AdminCreateExamen(this.examen);

  @override
  List<Object?> get props => [examen];
}

class AdminUpdateExamen extends AdminExamenEvent {
  final Examen examen;
  const AdminUpdateExamen(this.examen);

  @override
  List<Object?> get props => [examen];
}

class AdminDeleteExamen extends AdminExamenEvent {
  final String id;
  const AdminDeleteExamen(this.id);

  @override
  List<Object?> get props => [id];
}
