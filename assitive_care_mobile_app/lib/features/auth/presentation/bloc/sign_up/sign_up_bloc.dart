import 'package:assitive_care_mobile_app/features/auth/data/sign_up_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'sign_up_event.dart';
import 'sign_up_state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  SignupBloc() : super(const SignupInitial()) {
    on<SignupSubmitted>(_onSubmitted);
  }

  final SignupService _service = SignupService();

  Future<void> _onSubmitted(
    SignupSubmitted event,
    Emitter<SignupState> emit,
  ) async {
    emit(const SignupLoading());
    try {
      await _service.signup(
        name: event.name,
        email: event.email,
        password: event.password,
        confirmPassword: event.confirmPassword,
      );
      emit(const SignupSuccess());
    } catch (e) {
      emit(SignupError(e.toString().replaceFirst('Exception: ', '')));
    }
  }
}
