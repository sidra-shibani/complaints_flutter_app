import 'package:bloc/bloc.dart';
import 'package:complaints_app/bussiness/Auth_cubit.dart/login_cubit.dart';

import 'package:complaints_app/datasource/model/register_model.dart';
import 'package:complaints_app/datasource/repository/auth_repo.dart';
import 'package:flutter/material.dart';

class SignUpCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController passwordConController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController nidController = TextEditingController();

  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  SignUpCubit(this.repository) : super(AuthInitial());

  Future<void> signUp(RegisterUser registerData) async {
    emit(AuthLoading());

    try {
      final result = await repository.signUp(registerData);

      result.fold(
        (error) {
          emit(AuthError(error.message));
        },
        (response) async {
          emit(AuthLoadedRegister(response));
        },
      );
    } catch (e) {
      emit(AuthError('An unexpected error occurred.'));
    }
  }
}
