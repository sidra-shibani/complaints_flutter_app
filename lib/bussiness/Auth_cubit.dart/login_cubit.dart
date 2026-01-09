import 'package:bloc/bloc.dart';

import 'package:complaints_app/datasource/model/login_model.dart';
import 'package:complaints_app/datasource/model/otp_model.dart';
import 'package:complaints_app/datasource/model/register_model.dart';
import 'package:complaints_app/datasource/repository/auth_repo.dart';

import 'package:flutter/material.dart';

part 'Auth_state.dart';

class LoginCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  LoginCubit(this.repository) : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());

    try {
      final result = await repository.login(email, password);

      result.fold(
        (error) {
          emit(AuthError(error.message));
        },
        (response) async {
          emit(AuthLoadedLogin(response));
        },
      );
    } catch (e) {
      emit(AuthError('An unexpected error occurred.'));
    }
  }
}
