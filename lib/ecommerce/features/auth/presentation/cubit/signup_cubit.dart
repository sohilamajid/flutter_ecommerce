import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/cubit/signup_state.dart';
import 'package:flutter_iti/services/firebase_auth_service.dart';


class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitial());

  Future<void> signup(String email, String password) async {
    emit(SignUpLoading());
    try {
      User? user = await FirebaseAuthService.instance.register(email, password);
      emit(SignUpSuccess(user: user));
    } on FirebaseAuthException catch (e) {
      emit(SignUpFailure(e.message ?? 'Failed to create account'));
    }
  }
}
