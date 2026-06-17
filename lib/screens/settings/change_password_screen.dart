import 'package:flutter/material.dart';
import '../../services/user_service.dart';
class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState
    extends State<ChangePasswordScreen> {

  final currentPasswordController =
  TextEditingController();

  final newPasswordController =
  TextEditingController();

  final confirmPasswordController =
  TextEditingController();
  final UserService userService =
  UserService();
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Change Password"),
      ),

      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(20),

          child: Column(

            children: [

              TextField(

                controller:
                currentPasswordController,

                obscureText: true,

                decoration: const InputDecoration(
                  labelText: "Current Password",
                ),

              ),

              const SizedBox(height: 20),

              TextField(

                controller:
                newPasswordController,

                obscureText: true,

                decoration: const InputDecoration(
                  labelText: "New Password",
                ),

              ),

              const SizedBox(height: 20),

              TextField(

                controller:
                confirmPasswordController,

                obscureText: true,

                decoration: const InputDecoration(
                  labelText: "Confirm Password",
                ),

              ),

              const SizedBox(height: 30),

              SizedBox(

                width: double.infinity,

                child: ElevatedButton(

                  onPressed: () async {

                    if (newPasswordController.text !=
                        confirmPasswordController.text) {

                      ScaffoldMessenger.of(context).showSnackBar(

                        const SnackBar(

                          content: Text(
                            "Passwords do not match",
                          ),

                        ),

                      );

                      return;

                    }

                    bool success =
                    await userService.changePassword(

                      currentPasswordController.text,

                      newPasswordController.text,

                    );

                    if (!mounted) return;

                    if (success) {

                      ScaffoldMessenger.of(context).showSnackBar(

                        const SnackBar(

                          content: Text(
                            "Password updated successfully",
                          ),

                        ),

                      );

                      Navigator.pop(context);

                    } else {

                      ScaffoldMessenger.of(context).showSnackBar(

                        const SnackBar(

                          content: Text(
                            "Failed to update password",
                          ),

                        ),

                      );

                    }

                  },

                  child: const Text(
                    "Update Password",
                  ),

                ),

              ),

            ],

          ),

        ),

      ),

    );

  }

}