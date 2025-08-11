import 'package:ai_book_app/features/auth/presintitation/controllers/auht_controller.dart';
import 'package:ai_book_app/features/book/presentation/screens/book_summary_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  final controller = Get.find<AuthController>();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      hintStyle: GoogleFonts.poppins(color: Colors.grey.shade500, fontSize: 16),
      hintText: hint,
      filled: true,
      fillColor: Colors.grey.shade100,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "Ro‘yxatdan o‘tish",
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hisob yarating va sevimli kitoblaringizga erishing 📚",
                  style: GoogleFonts.poppins(
                    color: Colors.blueGrey,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 30),

                // Ism
                Text(
                  "Ism",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: nameController,
                  decoration: _inputDecoration("Ismingizni kiriting"),
                  validator: (value) =>
                      value!.isEmpty ? "Iltimos, ismingizni kiriting" : null,
                ),
                const SizedBox(height: 20),

                // Email
                Text(
                  "Email",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: emailController,
                  decoration: _inputDecoration("Emailingizni kiriting"),
                  validator: (value) {
                    if (value!.isEmpty) return "Iltimos, emailingizni kiriting";
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return "Iltimos, to‘g‘ri email kiriting";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Parol
                Text(
                  "Parol",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: _inputDecoration("Parolingizni kiriting"),
                  validator: (value) {
                    if (value!.isEmpty) return "Iltimos, parolingizni kiriting";
                    if (value.length < 6) {
                      return "Parol kamida 6 belgidan iborat bo‘lishi kerak";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "Parolni unutdingizmi?",
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Obx(
                  () => ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      elevation: 0,
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        try {
                          await controller.register(
                            emailController.text.trim(),
                            passwordController.text.trim(),
                          );
                          if (mounted) {
                            Get.offAll(() => const SummaryScreen());
                          }
                        } catch (e) {
                          if (mounted) {
                            Get.snackbar("Xato", e.toString());
                          }
                        }
                      }
                    },
                    child: controller.isLoading.value
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            "Ro‘yxatdan o‘tish",
                            style: GoogleFonts.aBeeZee(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Hisobingiz bormi?",
                      style: GoogleFonts.poppins(
                        color: Colors.blueGrey,
                        fontSize: 15,
                      ),
                    ),
                    TextButton(
                      onPressed: () => Get.back(),
                      child: Text(
                        "Kirish",
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                Center(
                  child: Column(
                    children: [
                      Text(
                        "Ro‘yxatdan o‘tish tugmasini bosish orqali",
                        style: GoogleFonts.poppins(
                          color: Colors.blueGrey,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        "Foydalanish shartlari va Maxfiylik siyosatiga rozilik bildirasiz",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
