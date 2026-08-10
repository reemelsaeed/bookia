import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokia_app/features/authentication/data/models/auth_model.dart';

import 'package:pokia_app/features/authentication/data/repo/login_repo.dart';
import 'package:pokia_app/features/authentication/logic/cubit/register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final AuthRepository authRepository;

  RegisterCubit(this.authRepository) : super(RegisterInitial());

  Future<void> register(RegisterRequest request) async {
    emit(RegisterLoading());
    try {
      final registeredUser = await authRepository.register(request);
      emit(RegisterSuccess(registeredUser));
    } catch (e) {
      emit(RegisterError(e.toString()));
    }
  }
}
