part of 'admin_examen_bloc.dart';

abstract class AdminExamenState extends Equatable {
  const AdminExamenState();

  @override
  List<Object?> get props => [];
}

class AdminExamenInitial extends AdminExamenState {
  const AdminExamenInitial();
}

class AdminExamenLoading extends AdminExamenState {
  const AdminExamenLoading();
}

class AdminExamenSuccess extends AdminExamenState {
  final Examen examen;
  const AdminExamenSuccess(this.examen);

  @override
  List<Object?> get props => [examen];
}

class AdminExamenDeleted extends AdminExamenState {
  const AdminExamenDeleted();
}

class AdminExamenError extends AdminExamenState {
  final String message;
  const AdminExamenError(this.message);

  @override
  List<Object?> get props => [message];
}
