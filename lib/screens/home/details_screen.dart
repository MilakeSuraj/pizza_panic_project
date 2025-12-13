// ignore_for_file: deprecated_member_use, non_constant_identifier_names

import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../constants/index.dart';
import '../../models/order.dart';
import '../../models/pizza.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/order_provider.dart';
import 'home_screen.dart';
import 'widgets/custom_back_button.dart';
import 'widgets/index.dart';

class DetailsScreen extends ConsumerStatefulWidget {
  final Pizza pizza;
  const DetailsScreen({super.key, required this.pizza});

  @override
  ConsumerState<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends ConsumerState<DetailsScreen>
    with SingleTickerProviderStateMixin {
  int _quantity = 1;
  late final PageController _pc;
  Timer? _autoTimer;
  final TextEditingController _addressController = TextEditingController();
  double _dragX = 0.0;
  double _knobWidth = 220.0;
  double _maxDrag = 0.0;
  late final AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _knobWidth = 120.0;
    _pc = PageController(initialPage: 10000);

    _autoTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      try {
        if (_pc.hasClients) {
          _pc.nextPage(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
        }
      } catch (_) {}
    });

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _pc.dispose();
    _animController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _animateKnobTo(
    double target, {
    Curve curve = Curves.easeOut,
    int durationMs = 350,
  }) {
    _animController.duration = Duration(milliseconds: durationMs);
    final start = _dragX;
    final animation = Tween<double>(begin: start, end: target)
        .animate(CurvedAnimation(parent: _animController, curve: curve));

    void listener() => setState(() => _dragX = animation.value);

    _animController.removeListener(listener);
    _animController.addListener(listener);
    _animController.reset();

    return _animController.forward().whenComplete(() {
      _animController.removeListener(listener);
    });
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final imgName = widget.pizza.image.split('.').first;
    final base = imgName.endsWith('_1')
        ? imgName.substring(0, imgName.length - 2)
        : imgName;

    final imgs = [
      'assets/images/${base}_1.png',
      'assets/images/${base}_2.png',
      'assets/images/${base}_3.png',
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            // MAIN SCROLL CONTENT
            SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 300,
                    child: PageView.builder(
                      controller: _pc,
                      reverse: false,
                      itemBuilder: (context, i) => ClipRRect(
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        ),
                        child: Image.asset(
                          imgs[i % imgs.length],
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // WHITE CARD
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    transform: Matrix4.translationValues(0, -40, 0),
                    decoration: BoxDecoration(
                        color: AppColors.surfaceColor(brightness),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: const [
                          BoxShadow(color: Colors.black12, blurRadius: 8)
                        ]),
                    padding: const EdgeInsets.fromLTRB(18, 24, 18, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '\$${widget.pizza.price.toStringAsFixed(2)}',
                          style: TextStyle(
                            color: Colors.orange[700],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(widget.pizza.name,
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Row(children: [
                          Row(
                              children: List.generate(
                                  5,
                                  (i) => Icon(
                                        Icons.star,
                                        size: 16,
                                        color:
                                            i < 4 ? Colors.orange : Colors.grey,
                                      ))),
                          const SizedBox(width: 8),
                          const Text('4.0',
                              style: TextStyle(color: Colors.grey)),
                        ]),
                        const SizedBox(height: 16),
                        const Text('Ingredients',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ingredientChip('Cheese', 'cheese'),
                            ingredientChip('Mushroom', 'mushroom'),
                            ingredientChip('Olive', 'olive'),
                            ingredientChip('Pepper', 'pepper'),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => setState(() => _quantity =
                                  (_quantity > 1 ? _quantity - 1 : 1)),
                              icon: const Icon(Icons.remove_circle_outline),
                            ),
                            Text('$_quantity',
                                style: const TextStyle(fontSize: 16)),
                            IconButton(
                              onPressed: () => setState(() => _quantity++),
                              icon: const Icon(Icons.add_circle_outline),
                            ),
                            const Spacer(),
                            Text(
                              '\$${(widget.pizza.price * _quantity).toStringAsFixed(2)}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 18),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _addressController,
                          decoration: const InputDecoration(
                            labelText: 'Delivery address',
                            border: UnderlineInputBorder(
                                borderSide: BorderSide.none),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 120),
                ],
              ),
            ),

            // FLOATING ADD BUTTON
            Positioned(
              right: 34,
              top: 240,
              child: FloatingActionButton(
                backgroundColor: Colors.orange,
                onPressed: () => setState(() => _quantity++),
                child: const Icon(Icons.add),
              ),
            ),

            // SWIPE-TO-ORDER BAR
            Positioned(
              left: 16,
              right: 16,
              bottom: 20,
              child: LayoutBuilder(builder: (context, constraints) {
                final totalWidth = constraints.maxWidth;
                final max =
                    (totalWidth - _knobWidth).clamp(0.0, double.infinity);
                _maxDrag = max;
                final percent =
                    _maxDrag > 0 ? (_dragX / _maxDrag).clamp(0.0, 1.0) : 0.0;
                final fillWidth = (_dragX + _knobWidth).clamp(0.0, totalWidth);

                return SizedBox(
                  height: 64,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(32),
                    child: Stack(
                      children: [
                        Container(
                          height: 64,
                          color: Colors.grey,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: const Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                SizedBox(width: 12),
                                Padding(
                                  padding: EdgeInsets.only(right: 8.0),
                                  child: Text(
                                    'Swipe to order',
                                    style: TextStyle(color: Colors.white70),
                                  ),
                                )
                              ]),
                        ),

                        Positioned(
                          left: 0,
                          top: 0,
                          child: Container(
                            width: fillWidth,
                            height: 64,
                            decoration: const BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.horizontal(
                                  right: Radius.circular(28)),
                            ),
                          ),
                        ),

                        if (percent > 0)
                          Positioned(
                            left: 20,
                            top: 0,
                            bottom: 0,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                '${(percent * 100).round()}%',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),

                        // DRAG KNOB
                        Positioned(
                          left: _dragX,
                          top: 0,
                          child: GestureDetector(
                            onPanUpdate: (details) {
                              if (_animController.isAnimating) {
                                _animController.stop();
                              }
                              setState(() {
                                _dragX = (_dragX + details.delta.dx)
                                    .clamp(0.0, _maxDrag);
                              });
                            },
                            onPanEnd: (details) async {
                              final threshold = _maxDrag * 0.75;

                              if (_dragX >= threshold) {
                                if (_addressController.text.trim().isEmpty) {
                                  _showErrorPopup(
                                      'Please enter delivery address');
                                  await _animateKnobTo(0.0,
                                      curve: Curves.easeOutBack);
                                  return;
                                }

                                await _animateKnobTo(_maxDrag,
                                    curve: Curves.easeOutBack);

                                final user = ref.read(authProvider);

                                if (user == null) {
                                  _showErrorPopup(
                                      'Please log in to place an order',
                                      onOk: () {
                                    _animateKnobTo(0.0,
                                        curve: Curves.easeOutBack);
                                  });
                                  return;
                                }

                                final id = const Uuid().v4();
                                final order = Order(
                                  id: id,
                                  pizza: widget.pizza,
                                  customerName: user.name,
                                  address: _address_controller_text_or_empty(
                                      _addressController),
                                  quantity: _quantity,
                                  userEmail: user.email,
                                );

                                await ref
                                    .read(ordersProvider.notifier)
                                    .addOrder(order);

                                // Update user's orders list
                                final updatedOrders = [
                                  ...user.orders,
                                  order.id
                                ];
                                final updatedUser = User(
                                  name: user.name,
                                  email: user.email,
                                  password: user.password,
                                  token: user.token,
                                  orders: updatedOrders,
                                );
                                await ref
                                    .read(authProvider.notifier)
                                    .updateUser(updatedUser);

                                // Assign any existing orders with empty userEmail to this user
                                final allOrders = ref.read(ordersProvider);
                                if (allOrders.any((o) => o.userEmail.isEmpty)) {
                                  await ref
                                      .read(ordersProvider.notifier)
                                      .assignOrdersToUser(user.email);
                                }

                                // Play success sound
                                final player = AudioPlayer();
                                try {
                                  await player.play(
                                      AssetSource('successed-295058.mp3'));
                                  // ignore: empty_catches
                                } catch (e) {}

                                // Show animated success popup (replacing the old AlertDialog)
                                _showSuccessPopup();

                                await Future.delayed(
                                    const Duration(milliseconds: 350));

                                _animateKnobTo(0.0, curve: Curves.easeIn);
                              } else {
                                _animateKnobTo(0.0, curve: Curves.easeOutBack);
                              }
                            },
                            child: Container(
                              width: _knobWidth,
                              height: 64,
                              decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 8,
                                    offset: Offset(0, 4),
                                  )
                                ],
                              ),
                              alignment: Alignment.center,
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Order Now',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(width: 8),
                                  Icon(Icons.arrow_forward_ios,
                                      color: Colors.white)
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }),
            ),

            // BACK BUTTON ALWAYS ON TOP
            const CustomBackButton(),
          ],
        ),
      ),
    );
  }

  /// Helper to show the animated success popup
  void _showSuccessPopup() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.transparent,
      pageBuilder: (_, __, ___) {
        return SuccessDialog(
          onOk: () {
            Navigator.of(context).pop(); // close dialog
            Navigator.of(context).pushReplacement(MaterialPageRoute(
                builder: (context) => const HomeScreen(initialIndex: 1)));
          },
        );
      },
    );
  }

  /// Helper to show the animated error popup
  void _showErrorPopup(String message, {VoidCallback? onOk}) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.transparent,
      pageBuilder: (_, __, ___) {
        return ErrorDialog(
          message: message,
          onOk: onOk ?? () => Navigator.of(context).pop(),
        );
      },
    );
  }
}

/// Utility to safely read address text (keeps original variable names intact)
String _address_controller_text_or_empty(TextEditingController c) {
  try {
    return c.text.trim();
  } catch (_) {
    return '';
  }
}
