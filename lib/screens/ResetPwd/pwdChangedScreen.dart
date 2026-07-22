import 'package:citi_guide/Constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PwdChangedScreen extends StatefulWidget {
  const PwdChangedScreen({super.key});

  @override
  State<PwdChangedScreen> createState() => _PwdChangedScreenState();
}

class _PwdChangedScreenState extends State<PwdChangedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.backgroundColor,
      body: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ── Success Icon ───────────────────────────────────────────
              Container(
                height: 120,
                width: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Constants.secondaryColor.withOpacity(0.1),
                  border: Border.all(
                    color: Constants.secondaryColor.withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: const Icon(
                  FontAwesomeIcons.check,
                  color: Constants.secondaryColor,
                  size: 60,
                ),
              ),
              
              const SizedBox(height: 32),

              // ── Title ──────────────────────────────────────────────────
              const Text(
                "Password Changed",
                style: TextStyle(
                  color: Constants.textPrimaryColor,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                ),
              ),

              const SizedBox(height: 12),

              // ── Subtitle ──────────────────────────────────────────────
              const Text(
                "Your password has been changed successfully.",
                style: TextStyle(
                  color: Constants.textSecondaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              // ── Back to Login Button ──────────────────────────────────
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
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 24,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            FontAwesomeIcons.arrowLeft,
                            color: Colors.white,
                            size: 18,
                          ),
                          SizedBox(width: 10),
                          Text(
                            "Back to Login",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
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