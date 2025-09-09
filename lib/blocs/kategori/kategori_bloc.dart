import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'kategori_event.dart';
import 'kategori_state.dart';

class KategoriBloc extends Bloc<KategoriEvent, KategoriState> {
  final ApiService apiService;

  KategoriBloc({required this.apiService}) : super(KategoriInitial()) {
    on<LoadKategoriEvent>(_onLoadKategori);
  }

  Future<void> _onLoadKategori(
    LoadKategoriEvent event,
    Emitter<KategoriState> emit,
  ) async {
    emit(KategoriLoading());
    
    try {
      final response = await apiService.getKategoriList();
      
      if (response.success && response.dataList != null) {
        emit(KategoriLoaded(kategoriList: response.dataList!));
      } else {
        emit(KategoriError(message: response.message));
      }
    } catch (e) {
      emit(KategoriError(message: 'Failed to load kategori: $e'));
    }
  }
}