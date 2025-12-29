import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_view.dart';
import 'main_tabs_page.dart';

class StarterGate extends StatefulWidget {
  const StarterGate({super.key});

  @override
  State<StarterGate> createState() => _StarterGateState();
}

class _StarterGateState extends State<StarterGate> {
  @override
  void initState() {
    super.initState();
    _openNext();
  }

  Future<void> _openNext() async {
    await Future.delayed(const Duration(seconds: 2));
    final next = FirebaseAuth.instance.currentUser == null
        ? const LoginView()
        : const MainTabsPage();
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => next),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF1877F2),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.facebook, size: 100, color: Colors.white),
            SizedBox(height: 20),
            Text(
              'facebook',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: -1,
              ),
            ),
            SizedBox(height: 50),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
