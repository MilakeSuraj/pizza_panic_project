// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pizza_panic/screens/auth/login_screen.dart';

import '../../providers/auth_provider.dart';
import '../../providers/order_provider.dart';
import '../orders/orders_screen.dart';
import '../profile/profile_screen.dart';
import 'details_screen.dart';
import 'widgets/pizza_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  final int initialIndex;
  const HomeScreen({super.key, this.initialIndex = 0});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late int _index;
  late final PageController _adsController;
  Timer? _adsTimer;
  int _currentAdIndex = 0;

  final List<String> adsImages = [
    "assets/images/ad1.jpg",
    "assets/images/ad2.jpg",
    "assets/images/ad3.jpg",
  ];

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
    _adsController = PageController(initialPage: 1000);
    _startAdsSlider();
  }

  @override
  void dispose() {
    _adsTimer?.cancel();
    _adsController.dispose();
    super.dispose();
  }

  // Main build
  @override
  Widget build(BuildContext context) {
    final pizzasAsync = ref.watch(pizzasProvider);
    final user = ref.watch(authProvider);

    final pages = [
      _buildHomePage(pizzasAsync),
      const OrdersListWidget(),
      ProfileWidget(
        name: user?.name ?? 'Guest User',
        email: user?.email ?? 'guest@example.com',
        onLogout: _onLogout,
      ),
    ];

    return Scaffold(
      appBar: _buildAppBar(),
      body: SafeArea(child: IndexedStack(index: _index, children: pages)),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // Home page with pizza list
  Widget _buildHomePage(AsyncValue pizzasAsync) {
    return pizzasAsync.when(
      data: (pizzas) => RefreshIndicator(
        onRefresh: () async => ref.refresh(pizzasProvider),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const SizedBox(height: 10),
            _buildAdsSlider(),
            const SizedBox(height: 12),
            _buildPizzaList(pizzas),
          ],
        ),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Error: $e')),
    );
  }

  // Ads carousel slider
  Widget _buildAdsSlider() {
    return SizedBox(
      height: 120,
      child: PageView.builder(
        controller: _adsController,
        itemBuilder: (_, index) {
          final realIndex = index % adsImages.length;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(adsImages[realIndex], fit: BoxFit.cover),
            ),
          );
        },
        physics: const BouncingScrollPhysics(),
      ),
    );
  }

  // Pizza list
  Widget _buildPizzaList(pizzas) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: pizzas.length,
      itemBuilder: (context, i) {
        final p = pizzas[i];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: PizzaCard(
            pizza: p,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailsScreen(pizza: p)),
            ),
            onOrder: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailsScreen(pizza: p)),
            ),
          ),
        );
      },
    );
  }

  // App bar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.orange,
      centerTitle: true,
      automaticallyImplyLeading: false,
      title: _index == 0
          ? Image.asset('assets/images/logo.png', height: 60)
          : _index == 1
              ? const Text('All Orders', style: TextStyle(color: Colors.white))
              : const Text('Staff Profile',
                  style: TextStyle(color: Colors.white)),
    );
  }

  // Bottom navigation bar
  Widget _buildBottomNavBar() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.15),
                  blurRadius: 6,
                  offset: const Offset(-2, -2),
                ),
              ],
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.purple.withOpacity(0.25),
                  Colors.blue.withOpacity(0.05),
                ],
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem(index: 0, icon: Icons.home, label: "Home"),
                _buildNavItem(
                    index: 1, icon: Icons.local_pizza, label: "Orders"),
                _buildNavItem(index: 2, icon: Icons.person, label: "Staff"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Navigation item
  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final bool selected = _index == index;

    return GestureDetector(
      onTap: () => setState(() => _index = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOut,
        padding: EdgeInsets.symmetric(
          horizontal: selected ? 26 : 14,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF4A90E2)
              : Colors.white.withOpacity(0.35),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: selected ? Colors.white : Colors.black54,
              size: 22,
            ),
            if (selected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // Start ads auto-slider
  void _startAdsSlider() {
    _adsTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_adsController.hasClients) {
        _currentAdIndex = (_currentAdIndex + 1) % adsImages.length;
        _adsController.animateToPage(
          _adsController.page!.toInt() + 1,
          duration: const Duration(milliseconds: 480),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // Handle logout
  void _onLogout() async {
    await ref.read(authProvider.notifier).logout();
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }
}
