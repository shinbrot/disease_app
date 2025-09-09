import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../models/kategori_model.dart';
import '../models/penyakit_model.dart';
import '../models/response_model.dart';
import '../models/param_model.dart';
import 'dart:io';
import 'dart:typed_data';

class ApiService {
  static const String baseUrl = 'http://128.199.78.231:8002/api';
  late Dio _dio;

  ApiService() {
    _dio = Dio();
    _dio.options.baseUrl = baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);
    
    // Add interceptor for logging
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }

  // Kategori Services
  Future<ApiResponse<KategoriModel>> getKategoriList() async {
    try {
      final response = await _dio.get('/kategori/');
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final List<KategoriModel> kategoriList = data
            .map((json) => KategoriModel.fromJson(json))
            .toList();
        
        return ApiResponse.success(dataList: kategoriList);
      } else {
        return ApiResponse.error('Failed to load kategori');
      }
    } on DioException catch (e) {
      return ApiResponse.error(_handleDioError(e));
    } catch (e) {
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  // Penyakit Services
  Future<ApiResponse<PenyakitModel>> getPenyakitList() async {
    try {
      final response = await _dio.get('/penyakit/');
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final List<PenyakitModel> penyakitList = data
            .map((json) => PenyakitModel.fromJson(json))
            .toList();
        
        return ApiResponse.success(dataList: penyakitList);
      } else {
        return ApiResponse.error('Failed to load penyakit');
      }
    } on DioException catch (e) {
      return ApiResponse.error(_handleDioError(e));
    } catch (e) {
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  Future<ApiResponse<PenyakitModel>> searchPenyakit(SearchParam param) async {
    try {
      final response = await _dio.get(
        '/penyakit/',
        queryParameters: param.toQueryParams(),
      );
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final List<PenyakitModel> penyakitList = data
            .map((json) => PenyakitModel.fromJson(json))
            .toList();
        
        return ApiResponse.success(dataList: penyakitList);
      } else {
        return ApiResponse.error('Failed to search penyakit');
      }
    } on DioException catch (e) {
      return ApiResponse.error(_handleDioError(e));
    } catch (e) {
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  Future<ApiResponse<PenyakitModel>> createPenyakit(PenyakitParam param) async {
    try {
      FormData formData = FormData.fromMap(param.toJson());
      
      if (param.gambar != null) {
        if (kIsWeb) {
          // For web platform
          Uint8List bytes = await param.gambar!.readAsBytes();
          formData.files.add(MapEntry(
            'gambar',
            MultipartFile.fromBytes(
              bytes,
              filename: param.gambar!.path.split('/').last,
            ),
          ));
        } else {
          // For mobile/desktop platforms
          formData.files.add(MapEntry(
            'gambar',
            await MultipartFile.fromFile(
              param.gambar!.path,
              filename: param.gambar!.path.split('/').last,
            ),
          ));
        }
      }

      final response = await _dio.post('/penyakit/', data: formData);
      
      if (response.statusCode == 201) {
        final PenyakitModel penyakit = PenyakitModel.fromJson(response.data);
        return ApiResponse.success(data: penyakit, message: 'Penyakit berhasil ditambahkan');
      } else {
        return ApiResponse.error('Failed to create penyakit');
      }
    } on DioException catch (e) {
      return ApiResponse.error(_handleDioError(e));
    } catch (e) {
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  Future<ApiResponse<PenyakitModel>> updatePenyakit(int id, PenyakitParam param) async {
    try {
      FormData formData = FormData.fromMap(param.toJson());
      
      if (param.gambar != null) {
        if (kIsWeb) {
          // For web platform
          Uint8List bytes = await param.gambar!.readAsBytes();
          formData.files.add(MapEntry(
            'gambar',
            MultipartFile.fromBytes(
              bytes,
              filename: param.gambar!.path.split('/').last,
            ),
          ));
        } else {
          // For mobile/desktop platforms
          formData.files.add(MapEntry(
            'gambar',
            await MultipartFile.fromFile(
              param.gambar!.path,
              filename: param.gambar!.path.split('/').last,
            ),
          ));
        }
      }

      final response = await _dio.put('/penyakit/$id/', data: formData);
      
      if (response.statusCode == 200) {
        final PenyakitModel penyakit = PenyakitModel.fromJson(response.data);
        return ApiResponse.success(data: penyakit, message: 'Penyakit berhasil diupdate');
      } else {
        return ApiResponse.error('Failed to update penyakit');
      }
    } on DioException catch (e) {
      return ApiResponse.error(_handleDioError(e));
    } catch (e) {
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  Future<ApiResponse<void>> deletePenyakit(int id) async {
    try {
      final response = await _dio.delete('/penyakit/$id/');
      
      if (response.statusCode == 204) {
        return ApiResponse.success(message: 'Penyakit berhasil dihapus');
      } else {
        return ApiResponse.error('Failed to delete penyakit');
      }
    } on DioException catch (e) {
      return ApiResponse.error(_handleDioError(e));
    } catch (e) {
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout';
      case DioExceptionType.sendTimeout:
        return 'Send timeout';
      case DioExceptionType.receiveTimeout:
        return 'Receive timeout';
      case DioExceptionType.badResponse:
        return 'Server error: ${e.response?.statusCode}';
      case DioExceptionType.cancel:
        return 'Request cancelled';
      case DioExceptionType.connectionError:
        return 'Connection error';
      default:
        return 'Network error';
    }
  }
}