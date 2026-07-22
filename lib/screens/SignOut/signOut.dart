import 'package:citi_guide/Constants/constants.dart';
import 'package:citi_guide/screens/Dashboard/dashboard.dart';
import 'package:citi_guide/screens/SignUpPages/signUp2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SignOutScreen extends StatefulWidget {
  const SignOutScreen({super.key});

  @override
  State<SignOutScreen> createState() => _SignOutScreenState();
}

class _SignOutScreenState extends State<SignOutScreen> {
  bool _isLoading = false;

  // ─── Sign Out ──────────────────────────────────────────────────────────
  Future<void> _signOut() async {
    setState(() => _isLoading = true);
    try {
      await FirebaseAuth.instance.signOut();
      debugPrint("Signed out");
      
      if (!mounted) return;
      
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const SignUp2()),
        (route) => false,
      );
    } catch (e) {
      debugPrint('Sign out error: $e');
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.height < 700;

    return Scaffold(
      backgroundColor: Constants.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ── Logo ─────────────────────────────────────────────────
              Container(
                height: isSmallScreen ? 180 : 220,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(vertical: 15),
                child: Image.asset(
                  Constants.mainLogo,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => FaIcon(
                    FontAwesomeIcons.map,
                    size: isSmallScreen ? 120 : 150,
                    color: Constants.secondaryColor,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ── Thank You Text ──────────────────────────────────────
              Text(
                "Thanks For Using",
                style: TextStyle(
                  color: Constants.textPrimaryColor,
                  fontSize: isSmallScreen ? 18 : 22,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                "Citi Guide!",
                style: TextStyle(
                  color: Constants.secondaryColor,
                  fontSize: isSmallScreen ? 26 : 32,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              // ── Subtitle ─────────────────────────────────────────────
              Text(
                "We hope you enjoyed exploring\nyour city with us.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Constants.textSecondaryColor,
                  fontSize: isSmallScreen ? 12 : 14,
                  fontWeight: FontWeight.w400,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 40),

              // ── Back to Home Button ──────────────────────────────────
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: Constants.buttonGradient,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Constants.secondaryColor.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: _isLoading ? null : _signOut,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 24,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (_isLoading)
                            const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          else
                            Row(
                              children: const [
                                FaIcon(
                                  FontAwesomeIcons.house,
                                  color: Colors.white,
                                  size: 18,
                                ),
                                SizedBox(width: 12),
                                Text(
                                  "Back to Home",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(width: 12),
                                FaIcon(
                                  FontAwesomeIcons.arrowRight,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}