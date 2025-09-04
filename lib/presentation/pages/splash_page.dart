import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'home_screen.dart';
import 'welcome.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(curved);
    _fadeAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(curved);

    _goNext();
  }

  Future<void> _goNext() async {
    // Small delay to show the splash and allow Firebase to settle
    await Future.delayed(const Duration(seconds: 4));

    final currentUser = FirebaseAuth.instance.currentUser;
    if (!mounted) return;

    if (currentUser != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WelcomePAge()),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFB2EBF2), Color(0xFF81D4FA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Foreground decorative circles
          Positioned(
            top: -120.r,
            right: -80.r,
            child: _DecorCircle(size: 240.r, color: Colors.white.withValues(alpha: 0.15)),
          ),
          Positioned(
            bottom: -140.r,
            left: -90.r,
            child: _DecorCircle(size: 280.r, color: Colors.white.withValues(alpha: 0.12)),
          ),
          Positioned(
            top: 120.h,
            left: -40.w,
            child: _DecorCircle(size: 120.r, color: Colors.white.withValues(alpha: 0.10)),
          ),

          // Center content with animated text
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Text(
                      'Sankalp Hospital Chat App',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                            shadows: const [
                              Shadow(
                                blurRadius: 6,
                                color: Colors.white70,
                                offset: Offset(0, 0),
                              ),
                            ],
                          ),
                    ),
                  ),
                ),
                SizedBox(height: 18.h),
                const CircularProgressIndicator(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class _DecorCircle extends StatelessWidget {
  final double size;
  final Color color;

  const _DecorCircle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.2),
            blurRadius: 24,
            spreadRadius: 4,
          ),
        ],
      ),
    );
  }
}


