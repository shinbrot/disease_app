import 'package:equatable/equatable.dart';
import '../../models/penyakit_model.dart';

abstract class PenyakitState extends Equatable {
  const PenyakitState();

  @override
  List<Object> get props => [];
}

class PenyakitInitial extends PenyakitState {}

class PenyakitLoading extends PenyakitState {}

class PenyakitLoaded extends PenyakitState {
  final List<PenyakitModel> penyakitList;

  const PenyakitLoaded({required this.penyakitList});

  @override
  List<Object> get props => [penyakitList];
}

class PenyakitOperationSuccess extends PenyakitState {
  final String message;

  const PenyakitOperationSuccess({required this.message});

  @override
  List<Object> get props => [message];
}

class PenyakitError extends PenyakitState {
  final String message;

  const PenyakitError({required this.message});

  @override
  List<Object> get props => [message];
}