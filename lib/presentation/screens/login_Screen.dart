import 'package:complaints_app/bussiness/Auth_cubit.dart/login_cubit.dart';
import 'package:complaints_app/const/colors.dart';

import 'package:complaints_app/datasource/repository/auth_repo.dart';
import 'package:complaints_app/helper/core/SharedPreferencesHelper.dart';
import 'package:complaints_app/presentation/screens/HomePage_screen.dart';
import 'package:complaints_app/presentation/screens/SignUp_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool showPassword = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(context.read<AuthRepository>()),
      child: BlocListener<LoginCubit, AuthState>(
        listener: (context, state) async {
          if (state is AuthLoadedLogin) {
            final token = state.response.token;
            final name = state.response.user.name;

            if (token != null) {
              await SharedPreferencesHelper.saveToken(token);
              await SharedPreferencesHelper.saveName(name);

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => HomePageScreen()),
              );
            }
          }

          if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/mandela.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Center(
                    child: Builder(
                      builder: (formContext) {
                        final cubit = formContext.read<LoginCubit>();

                        return Form(
                          key: cubit.formkey,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "تسجيل الدخول",
                                style: TextStyle(
                                  color: AppColors.darkgreen,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "circe",
                                ),
                              ),

                              SizedBox(height: 30),

                              // حقل البريد
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(30),
                                  ),
                                ),
                                child: TextFormField(
                                  controller: cubit.emailController,
                                  textDirection: TextDirection.rtl,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "يرجى إدخال البريد الإلكتروني";
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    labelText: "البريد الإلكتروني",
                                    alignLabelWithHint: true,
                                    labelStyle: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.darkgreen,
                                    ),
                                    hintText: "example@email.com",
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.darkgreen,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    prefixIcon: Icon(
                                      Icons.email,
                                      color: AppColors.darkgreen,
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(height: 15),

                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(30),
                                  ),
                                ),
                                child: TextFormField(
                                  controller: cubit.passwordController,
                                  obscureText: !showPassword,
                                  textDirection: TextDirection.rtl,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "يرجى إدخال كلمة المرور";
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    labelText: "كلمة المرور",
                                    labelStyle: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.darkgreen,
                                    ),

                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    prefixIcon: Icon(
                                      Icons.lock,
                                      color: AppColors.darkgreen,
                                    ),
                                    suffixIcon: IconButton(
                                      color: AppColors.darkgreen,
                                      icon: Icon(
                                        showPassword
                                            ? Icons.visibility
                                            : Icons.visibility_off,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          showPassword = !showPassword;
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(height: 30),

                              BlocBuilder<LoginCubit, AuthState>(
                                builder: (context, state) {
                                  if (state is AuthLoading) {
                                    return ElevatedButton(
                                      onPressed: null,
                                      style: ElevatedButton.styleFrom(
                                        minimumSize: Size(double.infinity, 50),
                                        backgroundColor: Colors.yellow,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),
                                      child: CircularProgressIndicator(
                                        color: Colors.black,
                                      ),
                                    );
                                  }

                                  return ElevatedButton(
                                    onPressed: () {
                                      if (cubit.formkey.currentState!
                                          .validate()) {
                                        cubit.login(
                                          cubit.emailController.text.trim(),
                                          cubit.passwordController.text.trim(),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      minimumSize: Size(double.infinity, 50),
                                      backgroundColor: AppColors.darkgreen,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      "تسجيل الدخول",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: AppColors.background,
                                      ),
                                    ),
                                  );
                                },
                              ),

                              SizedBox(height: 10),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => SignUpScreen(),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      "سجّل الآن",
                                      style: TextStyle(
                                        color: AppColors.lightBlue,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "مستخدم جديد؟",
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: AppColors.darkgreen,
                                    ),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
