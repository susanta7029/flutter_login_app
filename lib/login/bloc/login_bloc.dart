import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';
import '../../repositories/auth_repository.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;

  LoginBloc({required this.authRepository}) : super(const LoginState()) {
    on<LoginEmailChanged>(_onEmailChanged);
    on<LoginPasswordChanged>(_onPasswordChanged);
    on<LoginSubmitted>(_onSubmitted);
  }

  void _onEmailChanged(LoginEmailChanged e, Emitter<LoginState> emit) {
    final valid = RegExp(r'^[\w\.-]+@[\w\.-]+\.[A-Za-z]{2,}\$').hasMatch(e.email);
    emit(state.copyWith(email: e.email, emailValid: valid, status: LoginStatus.initial, error: null));
  }

  void _onPasswordChanged(LoginPasswordChanged e, Emitter<LoginState> emit) {
    final valid = RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[^A-Za-z0-9]).{8,}\$').hasMatch(e.password);
    emit(state.copyWith(password: e.password, passwordValid: valid, status: LoginStatus.initial, error: null));
  }

  Future<void> _onSubmitted(LoginSubmitted e, Emitter<LoginState> emit) async {
    if (!state.isFormValid) {
      emit(state.copyWith(status: LoginStatus.failure, error: 'Please fix validation errors.'));
      return;
    }
    emit(state.copyWith(status: LoginStatus.submitting, error: null));
    try {
      await authRepository.login(email: state.email, password: state.password);
      emit(state.copyWith(status: LoginStatus.success));
    } catch (err) {
      emit(state.copyWith(status: LoginStatus.failure, error: err.toString()));
    }
  }
}
