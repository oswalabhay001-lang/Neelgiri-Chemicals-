import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Simulated biometric prompt (Face Unlock / Fingerprint) presented as a
/// bottom sheet, matching the native OS pattern most users already know.
class BiometricSheet extends StatefulWidget {
  final VoidCallback onSuccess;
  const BiometricSheet({super.key, required this.onSuccess});

  @override
  State<BiometricSheet> createState() => _BiometricSheetState();
}

class _BiometricSheetState extends State<BiometricSheet> {
  bool _scanning = false;

  void _scan() {
    setState(() => _scanning = true);
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      Navigator.of(context).pop();
      widget.onSuccess();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.lineLight, borderRadius: BorderRadius.circular(4))),
          const SizedBox(height: 20),
          Text('Verify it\'s you', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(
            'Use Face Unlock or Fingerprint to continue',
            style: TextStyle(fontSize: 12.5, color: AppColors.steel),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: _scanning ? null : _scan,
            child: Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.petrol.withValues(alpha: 0.1),
                border: Border.all(color: AppColors.petrol.withValues(alpha: 0.3), width: 2),
              ),
              alignment: Alignment.center,
              child: _scanning
                  ? const SizedBox(height: 28, width: 28, child: CircularProgressIndicator(strokeWidth: 2.4, color: AppColors.petrol))
                  : const Icon(Icons.fingerprint, size: 44, color: AppColors.petrol),
            ),
          ),
          const SizedBox(height: 16),
          Text(_scanning ? 'Scanning…' : 'Tap to scan', style: TextStyle(fontSize: 12, color: AppColors.steel)),
          const SizedBox(height: 18),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Use another method'),
          ),
        ],
      ),
    );
  }
}
