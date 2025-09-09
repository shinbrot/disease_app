import 'package:equatable/equatable.dart';
import '../../models/param_model.dart';

abstract class PenyakitEvent extends Equatable {
  const PenyakitEvent();

  @override
  List<Object> get props => [];
}

class LoadPenyakitEvent extends PenyakitEvent {
  const LoadPenyakitEvent();
}

class SearchPenyakitEvent extends PenyakitEvent {
  final SearchParam searchParam;

  const SearchPenyakitEvent({required this.searchParam});

  @override
  List<Object> get props => [searchParam];
}

class CreatePenyakitEvent extends PenyakitEvent {
  final PenyakitParam penyakitParam;

  const CreatePenyakitEvent({required this.penyakitParam});

  @override
  List<Object> get props => [penyakitParam];
}

class UpdatePenyakitEvent extends PenyakitEvent {
  final int id;
  final PenyakitParam penyakitParam;

  const UpdatePenyakitEvent({required this.id, required this.penyakitParam});

  @override
  List<Object> get props => [id, penyakitParam];
}

class DeletePenyakitEvent extends PenyakitEvent {
  final int id;

  const DeletePenyakitEvent({required this.id});

  @override
  List<Object> get props => [id];
}