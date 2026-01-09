import 'package:complaints_app/bussiness/Auth_cubit.dart/register_cubit.dart';
import 'package:complaints_app/const/colors.dart';
import 'package:complaints_app/datasource/model/register_model.dart';
import 'package:complaints_app/presentation/screens/OtpVer_Screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:complaints_app/bussiness/Auth_cubit.dart/login_cubit.dart';
import 'package:complaints_app/datasource/repository/auth_repo.dart';

import 'login_screen.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(context.read<AuthRepository>()),
      child: BlocListener<SignUpCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthLoadedRegister) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'تم إنشاء الحساب! تأكد من بريدك الالكتروني للتأكيد',
                ),
              ),
            );
            final signupCubit = context.read<SignUpCubit>();
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => OtpVerifyScreen(
                  email: signupCubit.emailController.text.trim(),
                ),
              ),
            );
          } else if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: SingleChildScrollView(
            child: Builder(
              builder: (formContext) {
                final signupCubit = formContext.read<SignUpCubit>();
                return Form(
                  key: signupCubit.formkey,

                  child: Column(
                    children: [
                      Container(
                        child: Image.asset('assets/images/mandela.jpg'),
                      ),
                      Text(
                        'إنشاء حساب جديد',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkgreen,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'الرجاء تعبئة البيانات التالية',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.darkgreen,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30),
                                ),
                              ),
                              child: TextFormField(
                                controller: signupCubit.nameController,
                                textDirection: TextDirection.rtl,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "يرجى إدخال الاسم";
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  labelText: "الأسم",
                                  alignLabelWithHint: true,
                                  labelStyle: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.darkgreen,
                                  ),

                                  hintStyle: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.darkgreen,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30),
                                ),
                              ),
                              child: TextFormField(
                                controller: signupCubit.emailController,
                                textDirection: TextDirection.rtl,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "يرجى إدخال البريد الالكتروني";
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  labelText: "البريد الالكتروني",
                                  alignLabelWithHint: true,
                                  labelStyle: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.darkgreen,
                                  ),

                                  hintStyle: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.darkgreen,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30),
                                ),
                              ),
                              child: TextFormField(
                                controller: signupCubit.phoneController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'الرجاء إدخال رقم الهاتف ';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  labelText: 'رقم الهاتف',

                                  alignLabelWithHint: true,
                                  labelStyle: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.darkgreen,
                                  ),

                                  hintStyle: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.darkgreen,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30),
                                ),
                              ),
                              child: TextFormField(
                                controller: signupCubit.nidController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'الرجاء إدخال رقم الوطني';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  labelText: 'رقم الوطني',

                                  alignLabelWithHint: true,
                                  labelStyle: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.darkgreen,
                                  ),

                                  hintStyle: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.darkgreen,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30),
                                ),
                              ),
                              child: TextFormField(
                                controller: signupCubit.passwordController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'الرجاء إدخال كلمة المرور';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  labelText: 'كلمة المرور',

                                  alignLabelWithHint: true,
                                  labelStyle: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.darkgreen,
                                  ),

                                  hintStyle: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.darkgreen,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30),
                                ),
                              ),
                              child: TextFormField(
                                controller: signupCubit.passwordConController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'الرجاء إدخال تأكيد كلمة المرور';
                                  }
                                  if (value !=
                                      signupCubit.passwordController.text) {
                                    return 'كلمة المرور غير متطابقة';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  labelText: 'تأكيد كلمة المرور',
                                  alignLabelWithHint: true,
                                  labelStyle: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.darkgreen,
                                  ),

                                  hintStyle: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.darkgreen,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      BlocBuilder<SignUpCubit, AuthState>(
                        builder: (context, state) {
                          if (state is AuthLoading) {
                            return ElevatedButton(
                              onPressed: null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.darkgreen,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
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
                          }

                          return ElevatedButton(
                            onPressed: () {
                              final cubit = context.read<SignUpCubit>();
                              if (cubit.formkey.currentState!.validate()) {
                                final user = RegisterUser(
                                  id: 0,
                                  name: cubit.nameController.text.trim(),
                                  email: cubit.emailController.text.trim(),
                                  phone: cubit.phoneController.text.trim(),
                                  nid: cubit.nidController.text.trim(),
                                  password: cubit.passwordController.text
                                      .trim(),
                                  passwordConfirmation: cubit
                                      .passwordConController
                                      .text
                                      .trim(),
                                );

                                cubit.signUp(user);
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(200, 50),
                              backgroundColor: AppColors.darkgreen,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: Text(
                              'إنشاء حساب',
                              style: TextStyle(
                                fontSize: 18,
                                color: AppColors.background,
                              ),
                            ),
                          );
                        },
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => LoginScreen()),
                          );
                        },
                        child: Text(
                          'لديك حساب مسبقا؟',
                          style: TextStyle(
                            fontSize: 15,
                            color: AppColors.darkgreen,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
