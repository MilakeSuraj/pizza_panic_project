import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../models/auth_mode.dart';

class AuthSection extends StatefulWidget {
  final AuthMode initialMode;
  final Function(String email, String password, BuildContext context)? onLogin;
  final Function(String name, String email, String password, String confirm,
      BuildContext context)? onSignup;

  const AuthSection({
    super.key,
    this.initialMode = AuthMode.login,
    this.onLogin,
    this.onSignup,
  });

  @override
  State<AuthSection> createState() => _AuthSectionState();
}

class _AuthSectionState extends State<AuthSection> {
  late AuthMode mode;
  late Image bgImage;

  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirmPass = TextEditingController();

  @override
  void initState() {
    super.initState();
    mode = widget.initialMode;
    bgImage = Image.asset("assets/images/bg.png", fit: BoxFit.cover);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      precacheImage(bgImage.image, context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          Positioned.fill(child: bgImage),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                    child: Container(
                      width: height * 0.48,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 22, vertical: 22),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: Colors.white30, width: 1.5),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white.withValues(alpha: 0.25),
                            Colors.white.withValues(alpha: 0.05),
                          ],
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildModeTitle(),
                          const SizedBox(height: 20),
                          _buildModeTabs(),
                          const SizedBox(height: 20),
                          _buildAnimatedForm(),
                          const SizedBox(height: 18),
                          _buildSwitchModeButton(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Mode title
  Widget _buildModeTitle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        mode == AuthMode.login ? "Staff Login" : "Staff Registration",
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  // Mode selection tabs
  Widget _buildModeTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildTab("Staff Login", AuthMode.login),
        _buildTab("Register", AuthMode.signup),
      ],
    );
  }

  // Tab widget
  Widget _buildTab(String title, AuthMode value) {
    final active = mode == value;
    return GestureDetector(
      onTap: () => _changeMode(value),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              color: active ? Colors.white : Colors.white60,
              fontSize: 16,
              fontWeight: active ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          if (active)
            Container(
              margin: const EdgeInsets.only(top: 3),
              height: 2,
              width: 40,
              color: Colors.white,
            )
        ],
      ),
    );
  }

  // Animated form switcher
  Widget _buildAnimatedForm() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (child, anim) => SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(anim),
        child: child,
      ),
      child: mode == AuthMode.login ? _buildLoginForm() : _buildSignupForm(),
    );
  }

  // Login form
  Widget _buildLoginForm() {
    return Column(
      key: const ValueKey("login"),
      children: [
        _buildInputField(email, Icons.person, "Staff Email"),
        const SizedBox(height: 12),
        _buildInputField(password, Icons.lock, "Password", isPassword: true),
        const SizedBox(height: 12),
        _buildSubmitButton("Login", true),
      ],
    );
  }

  // Signup form
  Widget _buildSignupForm() {
    return Column(
      key: const ValueKey("signup"),
      children: [
        _buildInputField(name, Icons.person, "Staff Name"),
        const SizedBox(height: 12),
        _buildInputField(email, Icons.email, "Staff Email"),
        const SizedBox(height: 12),
        _buildInputField(password, Icons.lock, "Password", isPassword: true),
        const SizedBox(height: 12),
        _buildInputField(confirmPass, Icons.lock_outline, "Confirm Password",
            isPassword: true),
        const SizedBox(height: 12),
        _buildSubmitButton("Register", false),
      ],
    );
  }

  // Input field
  Widget _buildInputField(
    TextEditingController controller,
    IconData icon,
    String hint, {
    bool isPassword = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white30),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white),
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white70),
        ),
      ),
    );
  }

  // Submit button
  Widget _buildSubmitButton(String text, bool isLogin) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          if (isLogin) {
            widget.onLogin?.call(email.text, password.text, context);
          } else {
            widget.onSignup?.call(
              name.text,
              email.text,
              password.text,
              confirmPass.text,
              context,
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white.withValues(alpha: 0.9),
          foregroundColor: Colors.black87,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
        ),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  // Switch mode button
  Widget _buildSwitchModeButton() {
    return GestureDetector(
      onTap: () {
        _changeMode(mode == AuthMode.login ? AuthMode.signup : AuthMode.login);
      },
      child: Text(
        mode == AuthMode.login
            ? "Not registered yet? Register as staff"
            : "Already have credentials? Login",
        style: const TextStyle(color: Colors.white, fontSize: 13),
      ),
    );
  }

  // Change auth mode
  void _changeMode(AuthMode newMode) {
    if (newMode != mode) {
      setState(() => mode = newMode);
    }
  }

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    confirmPass.dispose();
    super.dispose();
  }
}
