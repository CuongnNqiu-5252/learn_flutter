// repositories/auth_repository.dart

import 'package:dio/dio.dart';
import 'package:flutter_application_1/core/network/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/auth_model.dart';

abstract class AuthRepositoryInterface {
  Future<LoginResponse> login(LoginRequest request);
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
  Future<void> register(RegisterRequest request);
}

class AuthRepository implements AuthRepositoryInterface {
  final Dio _dio;
  final TokenStorage _tokenStorage;

  AuthRepository({required Dio dio, required TokenStorage tokenStorage})
    : _dio = dio,
      _tokenStorage = tokenStorage;

  @override
  Future<void> register(RegisterRequest request) async {
    try {
      await _dio.post('/users/register', data: request.toJson());
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final response = await _dio.post('/auth/login', data: request.toJson());

      final loginResponse = LoginResponse.fromJson(
        response.data as Map<String, dynamic>,
      );

      // Lưu token sau khi đăng nhập thành công
      await _tokenStorage.saveTokens(
        accessToken: loginResponse.accessToken,
        refreshToken: loginResponse.refreshToken,
      );

      return loginResponse;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _dio.post('/auth/logout');
    } catch (_) {
      // Bỏ qua lỗi network khi logout
    } finally {
      await _tokenStorage.clearAll();
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      if (token == null) return null;

      final response = await _dio.get('/auth/me');
      return UserModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) return null;
      throw _handleDioError(e);
    }
  }

  /// Chuyển đổi DioException thành thông báo lỗi dễ hiểu
  Exception _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return Exception('Kết nối mạng quá chậm. Vui lòng thử lại.');

      case DioExceptionType.connectionError:
        return Exception(
          'Không có kết nối mạng. Kiểm tra lại Wi-Fi hoặc dữ liệu di động.',
        );

      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        final message = e.response?.data?['message'] as String?;

        return switch (statusCode) {
          400 => Exception(message ?? 'Thông tin không hợp lệ.'),
          401 => Exception(message ?? 'Email hoặc mật khẩu không đúng.'),
          403 => Exception('Tài khoản của bạn bị hạn chế.'),
          404 => Exception('Không tìm thấy tài nguyên.'),
          422 => Exception(message ?? 'Dữ liệu không hợp lệ.'),
          429 => Exception('Quá nhiều yêu cầu. Vui lòng chờ một lúc.'),
          _ => Exception('Đã có lỗi xảy ra (${statusCode ?? 'unknown'}).'),
        };

      default:
        return Exception('Đã có lỗi xảy ra. Vui lòng thử lại.');
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    dio: ref.read(dioProvider),
    tokenStorage: ref.read(tokenStorageProvider),
  );
});
