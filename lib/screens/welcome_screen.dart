import 'package:flutter/material.dart';
import 'home_screen.dart';


class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const _bg = Color(0xFF039EA2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
            Padding(
            padding: const EdgeInsets.only(top: 139),
            child: SizedBox(
              width: 254.1, 
              child: const Text(
                'medinow',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: 2.2,
                ),
              ),
            ),
          ),



           Padding(
  padding: const EdgeInsets.only(bottom: 6),
  child: const Text(
    'Meditate With Us!',
    textAlign: TextAlign.center,
    style: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Colors.white,
    ),
  ),
),

Padding(
  padding: const EdgeInsets.only(top: 36),
  child: _PillButton(
    text: 'Sign in with Apple',
    background: Colors.white,
    foreground: Colors.black,
    onPressed: () {},
  ),
),

Padding(
  padding: const EdgeInsets.only(top: 13),
  child: _PillButton(
    text: 'Continue with Email or Phone',
    background: Color(0xFFBFF5F5),
    foreground: Colors.black,
    onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const HomeScreen()),
  );
},
  ),
),

Padding(
  padding: const EdgeInsets.only(top: 5),
  child: TextButton(
    onPressed: () {},
    style: TextButton.styleFrom(
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
    ),
    child: const Text(
      'Continue With Google',
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
),


              const Spacer(),

              Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Image.asset(
                  'assets/images/meditation.png',
                  fit: BoxFit.contain,
                  height: MediaQuery.of(context).size.height * 0.32,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  final String text;
  final Color background;
  final Color foreground;
  final VoidCallback onPressed;

  const _PillButton({
    required this.text,
    required this.background,
    required this.foreground,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
