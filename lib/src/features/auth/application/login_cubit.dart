import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  void toggleRememberMe(bool value) =>
      emit(state.copyWith(rememberMe: value));

  Future<void> login({required String email, required String password}) async {
    // Validación mínima (la validación fuerte está en el Form)
    emit(state.copyWith(status: LoginStatus.loading, errorMessage: null));
    try {
      // Simulación de IO / request
      await Future<void>.delayed(const Duration(seconds: 2));

      // ❗ Para DEMO: se valida contra una contraseña específica.
      final ok = email.trim().isNotEmpty && password == 'mambou';
      if (!ok) throw Exception('Credenciales inválidas');

      emit(state.copyWith(status: LoginStatus.success));
    } catch (e) {
      emit(state.copyWith(
        status: LoginStatus.failure,
        errorMessage: e.toString(),
      ));
      // Regresar a idle tras mostrar error (amigable para reintentar)
      await Future<void>.delayed(const Duration(milliseconds: 300));
      emit(state.copyWith(status: LoginStatus.idle));
    }
  }
}