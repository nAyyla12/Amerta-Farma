import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'login.dart';

class OnboardingKeamanan extends StatelessWidget {
  final VoidCallback? onStarted;

  const OnboardingKeamanan({super.key, this.onStarted});

  static const Color primaryColor = Color(0xFF176239);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  color: primaryColor,
                  child: Center(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 25,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: screenWidth * 0.38,
                              height: screenWidth * 0.38,
                              constraints: const BoxConstraints(
                                maxWidth: 180,
                                maxHeight: 180,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(55),
                              ),
                              child: const Icon(
                                Icons.shield_outlined,
                                color: Colors.white,
                                size: 100,
                              ),
                            ),

                            const SizedBox(height: 45),

                            const Text(
                              'Terjamin\nAsli & Aman',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 38,
                                fontWeight: FontWeight.bold,
                                height: 1.25,
                              ),
                            ),

                            const SizedBox(height: 42),

                            const Text(
                              'Belanja dari apotek resmi dan cek informasi produk sebelum membeli.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                height: 1.5,
                              ),
                            ),

                            const SizedBox(height: 48),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _buildDot(false),
                                _buildDot(false),
                                _buildDot(true),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Tombol mulai belanja
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 25, 24, 25),
                color: Colors.white,
                child: SizedBox(
                  width: double.infinity,
                  height: 82,
                  child: ElevatedButton(
                    onPressed: () {
                      if (onStarted != null) {
                        onStarted!();
                      } else {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF11796F),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: const Text(
                      'Mulai Belanja',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildDot(bool active) {
    return Container(
      width: active ? 48 : 16,
      height: 16,
      margin: const EdgeInsets.symmetric(horizontal: 7),
      decoration: BoxDecoration(
        color: active ? Colors.white : const Color(0xFF9CCBCB),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
