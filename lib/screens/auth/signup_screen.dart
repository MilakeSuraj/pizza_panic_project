import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_strings.dart';
import '../../models/auth_mode.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/snackbar_helper.dart';
import '../home/home_screen.dart';
import 'widgets/auth_section.dart';

class SignupScreen extends ConsumerWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthSection(
      initialMode: AuthMode.signup,
      onLogin: (email, password, context) => _handleLogin(
        email,
        password,
        context,
        ref,
      ),
      onSignup: (name, email, password, confirmPass, context) => _handleSignup(
        name,
        email,
        password,
        confirmPass,
        context,
        ref,
      ),
    );
  }

  Future<void> _handleLogin(
    String email,
    String password,
    BuildContext context,
    WidgetRef ref,
  ) async {
    if (email.isEmpty) {
      SnackbarHelper.showError(context, AppStrings.emailRequired);
      return;
    }

    if (password.isEmpty) {
      SnackbarHelper.showError(context, AppStrings.passwordRequired);
      return;
    }

    final success =
        await ref.read(authProvider.notifier).login(email, password);

    if (success && context.mounted) {
      SnackbarHelper.showSuccess(context, AppStrings.loginSuccess);
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else if (context.mounted) {
      SnackbarHelper.showError(context, AppStrings.loginFailed);
    }
  }

  Future<void> _handleSignup(
    String name,
    String email,
    String password,
    String confirmPass,
    BuildContext context,
    WidgetRef ref,
  ) async {
    if (name.isEmpty) {
      SnackbarHelper.showError(context, AppStrings.nameRequired);
      return;
    }

    if (email.isEmpty) {
      SnackbarHelper.showError(context, AppStrings.emailRequired);
      return;
    }

    if (password.isEmpty) {
      SnackbarHelper.showError(context, AppStrings.passwordRequired);
      return;
    }

    if (confirmPass.isEmpty) {
      SnackbarHelper.showError(context, AppStrings.confirmPasswordRequired);
      return;
    }

    if (password != confirmPass) {
      SnackbarHelper.showError(context, AppStrings.passwordsMismatch);
      return;
    }

    if (password.length < 6) {
      SnackbarHelper.showError(
        context,
        AppStrings.passwordTooShort,
      );
      return;
    }

    final success = await ref.read(authProvider.notifier).signUp(
          User(
            name: name,
            email: email,
            password: password,
          ),
        );

    if (success && context.mounted) {
      SnackbarHelper.showSuccess(context, AppStrings.signupSuccess);
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else if (context.mounted) {
      SnackbarHelper.showError(context, AppStrings.emailAlreadyExists);
    }
  }
}
