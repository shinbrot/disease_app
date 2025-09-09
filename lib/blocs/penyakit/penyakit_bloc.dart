import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'penyakit_event.dart';
import 'penyakit_state.dart';

class PenyakitBloc extends Bloc<PenyakitEvent, PenyakitState> {
  final ApiService apiService;

  PenyakitBloc({required this.apiService}) : super(PenyakitInitial()) {
    on<LoadPenyakitEvent>(_onLoadPenyakit);
    on<SearchPenyakitEvent>(_onSearchPenyakit);
    on<CreatePenyakitEvent>(_onCreatePenyakit);
    on<UpdatePenyakitEvent>(_onUpdatePenyakit);
    on<DeletePenyakitEvent>(_onDeletePenyakit);
  }

  Future<void> _onLoadPenyakit(
    LoadPenyakitEvent event,
    Emitter<PenyakitState> emit,
  ) async {
    emit(PenyakitLoading());
    
    try {
      final response = await apiService.getPenyakitList();
      
      if (response.success && response.dataList != null) {
        emit(PenyakitLoaded(penyakitList: response.dataList!));
      } else {
        emit(PenyakitError(message: response.message));
      }
    } catch (e) {
      emit(PenyakitError(message: 'Failed to load penyakit: $e'));
    }
  }

  Future<void> _onSearchPenyakit(
    SearchPenyakitEvent event,
    Emitter<PenyakitState> emit,
  ) async {
    emit(PenyakitLoading());
    
    try {
      final response = await apiService.searchPenyakit(event.searchParam);
      
      if (response.success && response.dataList != null) {
        emit(PenyakitLoaded(penyakitList: response.dataList!));
      } else {
        emit(PenyakitError(message: response.message));
      }
    } catch (e) {
      emit(PenyakitError(message: 'Failed to search penyakit: $e'));
    }
  }

  Future<void> _onCreatePenyakit(
    CreatePenyakitEvent event,
    Emitter<PenyakitState> emit,
  ) async {
    emit(PenyakitLoading());
    
    try {
      final response = await apiService.createPenyakit(event.penyakitParam);
      
      if (response.success) {
        emit(PenyakitOperationSuccess(message: response.message));
        // Reload data after successful creation
        add(const LoadPenyakitEvent());
      } else {
        emit(PenyakitError(message: response.message));
      }
    } catch (e) {
      emit(PenyakitError(message: 'Failed to create penyakit: $e'));
    }
  }

  Future<void> _onUpdatePenyakit(
    UpdatePenyakitEvent event,
    Emitter<PenyakitState> emit,
  ) async {
    emit(PenyakitLoading());
    
    try {
      final response = await apiService.updatePenyakit(event.id, event.penyakitParam);
      
      if (response.success) {
        emit(PenyakitOperationSuccess(message: response.message));
        // Reload data after successful update
        add(const LoadPenyakitEvent());
      } else {
        emit(PenyakitError(message: response.message));
      }
    } catch (e) {
      emit(PenyakitError(message: 'Failed to update penyakit: $e'));
    }
  }

  Future<void> _onDeletePenyakit(
    DeletePenyakitEvent event,
    Emitter<PenyakitState> emit,
  ) async {
    emit(PenyakitLoading());
    
    try {
      final response = await apiService.deletePenyakit(event.id);
      
      if (response.success) {
        emit(PenyakitOperationSuccess(message: response.message));
        // Reload data after successful deletion
        add(const LoadPenyakitEvent());
      } else {
        emit(PenyakitError(message: response.message));
      }
    } catch (e) {
      emit(PenyakitError(message: 'Failed to delete penyakit: $e'));
    }
  }
}