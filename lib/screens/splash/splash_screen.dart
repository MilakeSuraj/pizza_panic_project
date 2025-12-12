import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pizza_panic/screens/auth/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../home/home_screen.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  double progress = 0;
  bool loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!loaded) {
      Future.wait([
        precacheImage(const AssetImage('assets/images/logo.png'), context),
        precacheImage(const AssetImage('assets/images/bg.png'), context),
      ]).then((_) {
        loaded = true;
        _startProgress();
      });
    }
  }

  // Main build with splash animation
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildGradientBackground(),
          _buildLogoCenter(context),
          _buildProgressIndicator(),
        ],
      ),
    );
  }

  // Start progress animation
  void _startProgress() {
    Timer.periodic(const Duration(milliseconds: 25), (timer) {
      if (progress >= 1) {
        timer.cancel();
        _navigateAfterAuthLoaded();
      } else {
        setState(() => progress += 0.01);
      }
    });
  }

  // Check auth and navigate
  void _navigateAfterAuthLoaded() async {
    User? user;
    while (true) {
      user = ref.read(authProvider);
      if (user != null && user.token != null && user.token!.isNotEmpty) {
        break;
      }
      final tokenLoaded =
          (await SharedPreferences.getInstance()).getString("AUTH_TOKEN");
      if (tokenLoaded == null) {
        break;
      }
      await Future.delayed(const Duration(milliseconds: 150));
    }

    if (mounted) {
      final destination =
          (user != null && user.token != null && user.token!.isNotEmpty)
              ? const HomeScreen()
              : const LoginScreen();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => destination),
      );
    }
  }

  // Gradient background
  Widget _buildGradientBackground() {
    return Positioned.fill(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFA726), Color(0xFFF57C00)],
          ),
        ),
      ),
    );
  }

  // Logo in center
  Widget _buildLogoCenter(BuildContext context) {
    return Center(
      child: Image.asset(
        'assets/images/logo.png',
        width: MediaQuery.of(context).size.width * 0.75,
      ),
    );
  }

  // Progress indicator at bottom
  Widget _buildProgressIndicator() {
    return Positioned(
      bottom: 60,
      left: 0,
      right: 0,
      child: Column(
        children: [
          SizedBox(
            width: 180,
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              color: Colors.white,
              backgroundColor: Colors.white30,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "${(progress * 100).toInt()}%",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }
}
