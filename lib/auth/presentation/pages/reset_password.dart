import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hotel_booking/helper/show_snack_bar.dart';
import 'package:hotel_booking/widgets/custom_auth_button.dart';
import 'package:hotel_booking/widgets/custom_text_form_field.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  String? email;
  final formKey = GlobalKey<FormState>();
  bool isSending = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const SizedBox(height: 100),
                Image.asset("assets/images/reset-password.png"),
                const SizedBox(height: 32),
                const Text(
                  'Enter your email to receive password reset link',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 30),
                CustomTextFormField(
                  prefixIcon: const Icon(Icons.email),
                  hintText: 'Email',
                  onChanged: (value) {
                    email = value;
                  },
                ),
                const SizedBox(height: 20),
                CustomAuthButton(
                  text: isSending ? 'Sending...' : 'Send Reset Email',
                  color: Colors.blue,
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      setState(() => isSending = true);
                      try {
                        await FirebaseAuth.instance
                            .sendPasswordResetEmail(email: email!);
                        ShowSnackBar(context,
                            'Password reset email sent! Check your inbox.');
                        Navigator.pop(context); // Return to login
                      } on FirebaseAuthException catch (e) {
                        ShowSnackBar(context, e.message ?? 'Error occurred');
                      } finally {
                        setState(() => isSending = false);
                      }
                    }
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
