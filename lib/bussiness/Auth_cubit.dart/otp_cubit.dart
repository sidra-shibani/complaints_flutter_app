import 'package:bloc/bloc.dart';
import 'package:complaints_app/bussiness/Auth_cubit.dart/login_cubit.dart';

import 'package:complaints_app/datasource/repository/auth_repo.dart';
import 'package:flutter/material.dart';

class OtpCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  TextEditingController otpController = TextEditingController();

  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  OtpCubit(this.repository) : super(AuthInitial());

  Future<void> otpVer(String email, String otp) async {
    emit(AuthLoading());

    try {
      final result = await repository.otpver(email, otp);

      result.fold(
        (error) {
          emit(AuthError(error.message));
        },
        (response) async {
          emit(AuthLoadedOtp(response));
        },
      );
    } catch (e) {
      emit(AuthError('An unexpected error occurred.'));
    }
  }
}
