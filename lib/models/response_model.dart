import 'package:equatable/equatable.dart';

class ApiResponse<T> extends Equatable {
  final bool success;
  final String message;
  final T? data;
  final List<T>? dataList;

  const ApiResponse({
    required this.success,
    required this.message,
    this.data,
    this.dataList,
  });

  factory ApiResponse.success({T? data, List<T>? dataList, String? message}) {
    return ApiResponse<T>(
      success: true,
      message: message ?? 'Success',
      data: data,
      dataList: dataList,
    );
  }

  factory ApiResponse.error(String message) {
    return ApiResponse<T>(
      success: false,
      message: message,
    );
  }

  @override
  List<Object?> get props => [success, message, data, dataList];
}