import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'otp_screen.dart';

/// Two-step reset: verify identity via OTP, then set a new password.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _idController = TextEditingController();
  bool _verified = false;
  final _newPasswordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _idController.dispose();
    _newPasswordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _requestOtp() async {
    final verified = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => OtpScreen(mobile: '98200 11234')),
    );
    if (verified == true) setState(() => _verified = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset Password')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: _verified ? _resetForm() : _identityForm(),
        ),
      ),
    );
  }

  List<Widget> _identityForm() {
    return [
      Text(
        'Enter your Employee ID or registered mobile number. We\'ll send an OTP to verify it\'s you.',
        style: TextStyle(fontSize: 13, color: AppColors.steel),
      ),
      const SizedBox(height: 20),
      TextField(
        controller: _idController,
        decoration: const InputDecoration(labelText: 'Employee ID / Mobile number', prefixIcon: Icon(Icons.badge_outlined)),
      ),
      const SizedBox(height: 20),
      ElevatedButton(onPressed: _requestOtp, child: const Text('Send OTP')),
    ];
  }

  List<Widget> _resetForm() {
    return [
      Row(
        children: const [
          Icon(Icons.check_circle, color: AppColors.green, size: 18),
          SizedBox(width: 6),
          Text('Identity verified', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.green)),
        ],
      ),
      const SizedBox(height: 20),
      TextField(
        controller: _newPasswordController,
        obscureText: true,
        decoration: const InputDecoration(labelText: 'New password', prefixIcon: Icon(Icons.lock_outline)),
      ),
      const SizedBox(height: 12),
      TextField(
        controller: _confirmController,
        obscureText: true,
        decoration: const InputDecoration(labelText: 'Confirm new password', prefixIcon: Icon(Icons.lock_outline)),
      ),
      const SizedBox(height: 20),
      ElevatedButton(
        onPressed: () {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Password updated. Please sign in.')),
          );
        },
        child: const Text('Update Password'),
      ),
    ];
  }
}
