import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_booking/auth/presentation/bloc/auth_bloc.dart';
import 'package:hotel_booking/helper/show_snack_bar.dart';
import 'package:hotel_booking/owner/owner_navigation.dart';
import 'package:hotel_booking/widgets/bottom_nav_bar.dart';
import 'package:hotel_booking/widgets/custom_auth_button.dart';
import 'package:hotel_booking/widgets/custom_text_form_field.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  String? email;
  String? password;
  String? confirmPassword;
  String selectedRole = 'User';

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  GlobalKey<FormState> formKey = GlobalKey();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is RegisterLoading) {
          isLoading = true;
        } else if (state is RegisterSuccess) {
          isLoading = false;

          if (selectedRole == 'Owner') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const OwnerNavigation()),
            );
          } else {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const BottomNavBar()),
            );
          }
        } else if (state is RegisterFailure) {
          isLoading = false;
          ShowSnackBar(context, state.errMessage);
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: isLoading,
          child: Scaffold(
            backgroundColor: Colors.white,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Form(
                key: formKey,
                child: ListView(
                  children: [
                    Image.asset(
                      "assets/images/signup.png",
                      height: 330,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(height: 32),
                    const Center(
                      child: Text(
                        "Create new account",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    CustomTextFormField(
                      prefixIcon: const Icon(Icons.email, color: Colors.black),
                      onChanged: (data) => email = data,
                      hintText: "Email",
                    ),
                    const SizedBox(height: 10),
                    CustomTextFormField(
                      prefixIcon: const Icon(Icons.lock, color: Colors.black),
                      obsecureText: _obscurePassword,
                      hintText: "Password",
                      onChanged: (data) => password = data,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.black,
                        ),
                        onPressed: () => setState(() {
                          _obscurePassword = !_obscurePassword;
                        }),
                      ),
                    ),
                    const SizedBox(height: 10),
                    CustomTextFormField(
                      prefixIcon:
                          const Icon(Icons.lock_outline, color: Colors.black),
                      obsecureText: _obscureConfirmPassword,
                      hintText: "Confirm Password",
                      onChanged: (data) => confirmPassword = data,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureConfirmPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.black,
                        ),
                        onPressed: () => setState(() {
                          _obscureConfirmPassword = !_obscureConfirmPassword;
                        }),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: ['User', 'Owner'].map((role) {
                        final isSelected = selectedRole == role;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedRole = role;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 600),
                            curve: Curves.easeInOut,
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 28, vertical: 14),
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.black : Colors.white,
                              border: Border.all(color: Colors.black),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 6,
                                        offset: const Offset(0, 3),
                                      )
                                    ]
                                  : [],
                            ),
                            child: AnimatedDefaultTextStyle(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                              child: Text(role),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    CustomAuthButton(
                      text: "Sign up",
                      color: Colors.black,
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          if (password != confirmPassword) {
                            ShowSnackBar(context, "Passwords do not match");
                          } else {
                            BlocProvider.of<AuthBloc>(context).add(
                              RegisterEvent(
                                email: email!,
                                password: password!,
                                role: selectedRole,
                              ),
                            );
                          }
                        }
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Already have an account? ",
                          style: TextStyle(fontSize: 15, color: Colors.black),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            "Login",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
