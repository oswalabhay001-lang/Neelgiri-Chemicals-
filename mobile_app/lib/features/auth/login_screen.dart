import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/data/mock_data.dart';
import '../../core/state/session.dart';
import '../../core/theme/app_colors.dart';
import 'forgot_password_screen.dart';
import 'otp_screen.dart';
import 'widgets/biometric_sheet.dart';

enum _LoginMethod { password, employeeId, otp, pin }

/// Entry point of the app. Surfaces every login option called out in the
/// spec: username/password, employee ID, mobile+OTP, mobile+PIN, biometric
/// (Face/Fingerprint), Google (admin-only) and "remember this device".
/// Pattern lock is offered as the device-unlock alternative to PIN on the
/// biometric sheet, since it serves the same "quick re-entry" purpose.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  _LoginMethod _method = _LoginMethod.password;
  bool _obscure = true;
  bool _busy = false;
  final _idController = TextEditingController(text: 'NGP-0104');
  final _passwordController = TextEditingController();
  final _mobileController = TextEditingController(text: '98200 11234');
  final _pinControllers = List.generate(4, (_) => TextEditingController());

  @override
  void dispose() {
    _idController.dispose();
    _passwordController.dispose();
    _mobileController.dispose();
    for (final c in _pinControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _completeLogin() {
    setState(() => _busy = true);
    Future.delayed(const Duration(milliseconds: 650), () {
      if (!mounted) return;
      context.read<SessionController>().loginAs(MockData.currentUser);
    });
  }

  Future<void> _goToOtp() async {
    final verified = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => OtpScreen(mobile: _mobileController.text)),
    );
    if (verified == true) _completeLogin();
  }

  void _showBiometric() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => BiometricSheet(onSuccess: _completeLogin),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Brand(),
              const SizedBox(height: 32),
              Text('Welcome back', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text('Sign in to continue to OneERP', style: TextStyle(color: AppColors.steel, fontSize: 13)),
              const SizedBox(height: 22),
              _MethodSwitcher(method: _method, onChanged: (m) => setState(() => _method = m)),
              const SizedBox(height: 20),
              _buildForm(),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Switch(
                        value: context.watch<SessionController>().rememberDevice,
                        onChanged: (v) => context.read<SessionController>().setRememberDevice(v),
                      ),
                      const Text('Remember device', style: TextStyle(fontSize: 12.5)),
                    ],
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()),
                    ),
                    child: const Text('Forgot password?'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: _busy ? null : (_method == _LoginMethod.otp ? _goToOtp : _completeLogin),
                child: _busy
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white),
                      )
                    : Text(_method == _LoginMethod.otp ? 'Send OTP' : 'Sign In'),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text('or quick sign-in', style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _showBiometric,
                      icon: const Icon(Icons.fingerprint, size: 20),
                      label: const Text('Biometric'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _busy ? null : _completeLogin,
                      icon: const Icon(Icons.g_mobiledata_rounded, size: 24),
                      label: const Text('Google (Admin)'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Center(
                child: Text(
                  'Every employee signs in with credentials issued by Admin.',
                  style: TextStyle(fontSize: 11, color: AppColors.steel),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm() {
    switch (_method) {
      case _LoginMethod.password:
        return Column(
          children: [
            TextField(decoration: const InputDecoration(labelText: 'Username', prefixIcon: Icon(Icons.person_outline))),
            const SizedBox(height: 12),
            _passwordField(),
          ],
        );
      case _LoginMethod.employeeId:
        return Column(
          children: [
            TextField(
              controller: _idController,
              decoration: const InputDecoration(labelText: 'Employee ID', prefixIcon: Icon(Icons.badge_outlined)),
            ),
            const SizedBox(height: 12),
            _passwordField(),
          ],
        );
      case _LoginMethod.otp:
        return TextField(
          controller: _mobileController,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(
            labelText: 'Mobile number',
            prefixIcon: Padding(
              padding: EdgeInsets.only(left: 14, right: 8),
              child: Text('+91', style: TextStyle(fontWeight: FontWeight.w600)),
            ),
            prefixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
          ),
        );
      case _LoginMethod.pin:
        return Column(
          children: [
            TextField(
              controller: _mobileController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Mobile number', prefixIcon: Icon(Icons.phone_iphone)),
            ),
            const SizedBox(height: 14),
            const Text('Enter 4-digit PIN', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Row(
              children: List.generate(4, (i) {
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: i == 3 ? 0 : 10),
                    child: TextField(
                      controller: _pinControllers[i],
                      obscureText: true,
                      maxLength: 1,
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(counterText: ''),
                    ),
                  ),
                );
              }),
            ),
          ],
        );
    }
  }

  Widget _passwordField() {
    return TextField(
      controller: _passwordController,
      obscureText: _obscure,
      decoration: InputDecoration(
        labelText: 'Password',
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined, size: 20),
          onPressed: () => setState(() => _obscure = !_obscure),
        ),
      ),
    );
  }
}

class _MethodSwitcher extends StatelessWidget {
  final _LoginMethod method;
  final ValueChanged<_LoginMethod> onChanged;
  const _MethodSwitcher({required this.method, required this.onChanged});

  static const _options = [
    (_LoginMethod.password, 'Password'),
    (_LoginMethod.employeeId, 'Employee ID'),
    (_LoginMethod.otp, 'Mobile OTP'),
    (_LoginMethod.pin, 'Mobile PIN'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _options.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final (value, label) = _options[i];
          final selected = value == method;
          return ChoiceChip(
            label: Text(label),
            selected: selected,
            onSelected: (_) => onChanged(value),
            selectedColor: AppColors.petrol,
            labelStyle: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: selected ? Colors.white : null),
            backgroundColor: Colors.transparent,
            side: BorderSide(color: selected ? AppColors.petrol : AppColors.lineLight),
            shape: const StadiumBorder(),
          );
        },
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [AppColors.amber, Color(0xFF8F5417)]),
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: const Text('NP', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('OneERP', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
            Text('NEELGIRI POLYPLAST', style: TextStyle(fontSize: 10.5, color: AppColors.steel, letterSpacing: .5)),
          ],
        ),
      ],
    );
  }
}
