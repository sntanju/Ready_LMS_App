import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ready_lms_app/presentation/auth/login/login_option_view.dart';
import 'package:ready_lms_app/presentation/auth/signup/signup_option_view.dart';
import '../../providers/storage_provider.dart';

class RoleView extends ConsumerStatefulWidget {
  const RoleView({super.key});

  @override
  ConsumerState<RoleView> createState() => _RoleViewState();
}

class _RoleViewState extends ConsumerState<RoleView> {
  String selectedRole = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [

              const SizedBox(height: 30),
              const Center(
                child: Text(
                  "Choose Your Role",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Select how you want to use this app",
              ),

              const SizedBox(height: 30),

              _roleCard(
                title: "Student",
                subtitle: "Explore courses",
                icon: Icons.school,
              ),

              const SizedBox(height: 16),

              _roleCard(
                title: "Instructor",
                subtitle: "Create courses, teach and earn",
                icon: Icons.menu_book,
              ),

              const Spacer(),

              /// Continue Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: selectedRole.isEmpty
                      ? null
                      : () async {
                    final storage = ref.read(storageProvider);
                    await storage.setRole(selectedRole);

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          //builder: (_) => const SignupView()),
                          builder: (_) => const SignupOptionsView()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedRole.isNotEmpty
                        ? Color(0xFF2563EB)
                        : Colors.blue.shade200,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    "Continue",
                    style: TextStyle(color: selectedRole.isNotEmpty ? Colors.white : Colors.black),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                   // MaterialPageRoute(builder: (_) => const SignupView()),
                    MaterialPageRoute(builder: (_) => const SignupOptionsView()),
                  );
                },
                child: const Text(
                  "Decide Later",
                ),
              ),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account? ",
                    style: TextStyle(color: Colors.grey),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const LoginOptionsView()),
                      );
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roleCard({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final isSelected = selectedRole == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = title;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFDBEAFE)
              : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade300,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [

            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: Colors.blue),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            if (isSelected)
              const Icon(Icons.check_circle, color: Colors.green),
          ],
        ),
      ),
    );
  }
}