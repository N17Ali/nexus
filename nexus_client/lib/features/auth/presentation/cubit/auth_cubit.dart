import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:nexus/features/auth/domain/repositories/auth_repository.dart';
import 'package:nexus/features/auth/domain/usecases/login.dart';
import 'package:nexus/features/auth/domain/usecases/logout.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final Login loginUseCase;
  final Logout logoutUseCase;
  final AuthRepository authRepository;
  Timer? _authTimer;

  AuthCubit({
    required this.loginUseCase,
    required this.logoutUseCase,
    required this.authRepository,
  }) : super(AuthInitial());

  Future<void> login(String username, String password) async {
    emit(AuthLoading());
    final result = await loginUseCase(
      LoginParams(userName: username, password: password),
    );
    result.fold((failure) => emit(AuthFailure(message: failure.message)), (
      token,
    ) {
      _initializeAuth(token);
    });
  }

  Future<void> logout() async {
    await logoutUseCase();
    _authTimer?.cancel();
    emit(AuthInitial());
  }

  void checkAuthStatus() async {
    final token = await authRepository.getToken();
    if (token != null) {
      if (JwtDecoder.isExpired(token)) {
        await logout();
      } else {
        _initializeAuth(token);
      }
    } else {
      emit(AuthInitial());
    }
  }

  void _initializeAuth(String token) {
    final Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
    final List<String> permissions = List<String>.from(
      decodedToken['Permission'] ?? [],
    );
    emit(AuthSuccess(token: token, permissions: permissions));
    _autoLogout(token);
  }

  void _autoLogout(String token) {
    final expiryDate = JwtDecoder.getExpirationDate(token);
    final timeToExpiry = expiryDate.difference(DateTime.now());
    _authTimer?.cancel();
    _authTimer = Timer(timeToExpiry, logout);
  }

  bool hasPermission(String permission) {
    if (state is AuthSuccess) {
      return (state as AuthSuccess).permissions.contains(permission);
    }
    return false;
  }

  bool hasAnyPermission(List<String> perms) {
    if (state is AuthSuccess) {
      final userPermissions = (state as AuthSuccess).permissions;
      return perms.any((p) => userPermissions.contains(p));
    }
    return false;
  }
}
