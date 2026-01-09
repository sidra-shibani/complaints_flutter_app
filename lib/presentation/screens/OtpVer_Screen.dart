import 'package:complaints_app/bussiness/Auth_cubit.dart/otp_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:complaints_app/bussiness/Auth_cubit.dart/login_cubit.dart';
import 'package:complaints_app/datasource/repository/auth_repo.dart';

import 'login_screen.dart';

class OtpVerifyScreen extends StatelessWidget {
  final String email;

  const OtpVerifyScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OtpCubit(context.read<AuthRepository>()),
      child: BlocListener<OtpCubit, AuthState>(
        listener: (context, state) async {
          if (state is AuthLoadedOtp) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('SignUp successful!')));

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => LoginScreen()),
            );
          } else if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: PopScope(
          canPop: false,

          child: Scaffold(
            backgroundColor: Colors.white,
            body: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/mandela.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Builder(
                        builder: (formContext) {
                          final otpCubit = formContext.read<OtpCubit>();
                          return Form(
                            key: otpCubit.formkey,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const SizedBox(height: 30),

                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(width: 30),
                                    const Text(
                                      'OTP',
                                      style: TextStyle(fontSize: 30),
                                    ),
                                  ],
                                ),

                                Padding(
                                  padding: const EdgeInsets.all(20),
                                  child: Column(
                                    children: [
                                      TextFormField(
                                        controller: otpCubit.otpController,

                                        validator: (value) {
                                          if (value == null ||
                                              value.trim().isEmpty) {
                                            return 'otp is required';
                                          }
                                          return null;
                                        },
                                        decoration: InputDecoration(
                                          hintText: 'Please enter your otp!',
                                          hintStyle: TextStyle(fontSize: 12),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Column(
                                  children: [
                                    BlocBuilder<OtpCubit, AuthState>(
                                      builder: (context, state) {
                                        if (state is AuthLoading) {
                                          return ElevatedButton(
                                            onPressed: null,
                                            style: ElevatedButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              backgroundColor: Colors.yellow,
                                            ),
                                            child: const SizedBox(
                                              height: 24,
                                              width: 24,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: Colors.white,
                                              ),
                                            ),
                                          );
                                        } else {
                                          return ElevatedButton(
                                            onPressed: () {
                                              final cubit = context
                                                  .read<OtpCubit>();
                                              final formState =
                                                  cubit.formkey.currentState;

                                              if (formState != null &&
                                                  formState.validate()) {
                                                final otp = cubit
                                                    .otpController
                                                    .text
                                                    .trim();

                                                print("otp: $otp");

                                                if (otp.isNotEmpty) {
                                                  cubit.otpVer(
                                                    email,
                                                    otpCubit.otpController.text
                                                        .trim(),
                                                  );
                                                } else {
                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    const SnackBar(
                                                      content: Text(
                                                        'Email and Password cannot be empty',
                                                      ),
                                                    ),
                                                  );
                                                }
                                              }
                                            },
                                            style: ElevatedButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              backgroundColor: Colors.yellow,
                                            ),
                                            child: Text('enter'),
                                          );
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
