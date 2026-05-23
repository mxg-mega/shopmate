import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/auth_repository.dart';

class PhoneVerificationDialog extends ConsumerStatefulWidget {
  const PhoneVerificationDialog({super.key});

  @override
  ConsumerState<PhoneVerificationDialog> createState() => _PhoneVerificationDialogState();
}

class _PhoneVerificationDialogState extends ConsumerState<PhoneVerificationDialog> {
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  
  String? _verificationId;
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _sendCode() async {
    setState(() => _isLoading = true);
    try {
      await ref.read(authRepositoryProvider).verifyPhoneNumber(
            phoneNumber: _phoneController.text.trim(),
            verificationCompleted: (credential) async {
              await _linkCredential(credential);
            },
            verificationFailed: (e) {
              _showError(e.message ?? 'Verification failed');
            },
            codeSent: (verificationId, resendToken) {
              setState(() {
                _verificationId = verificationId;
                _isLoading = false;
              });
            },
            codeAutoRetrievalTimeout: (id) => _verificationId = id,
          );
    } catch (e) {
      _showError(e.toString());
    }
  }

  Future<void> _verifyOtp() async {
    if (_verificationId == null) return;
    setState(() => _isLoading = true);
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: _otpController.text.trim(),
      );
      await _linkCredential(credential);
    } catch (e) {
      _showError(e.toString());
    }
  }

  Future<void> _linkCredential(PhoneAuthCredential credential) async {
    try {
      await ref.read(authRepositoryProvider).linkWithCredential(credential);
      if (mounted) {
        Navigator.of(context).pop(true);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Phone number verified and linked successfully!')),
        );
      }
    } catch (e) {
      _showError(e.toString());
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Verify Phone Number'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_verificationId == null) ...[
              const Text('Enter your phone number to receive a verification code.'),
              const SizedBox(height: 16),
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Phone (+234...)',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.phone),
                ),
              ),
            ] else ...[
              const Text('Enter the 6-digit code sent to your phone.'),
              const SizedBox(height: 16),
              TextField(
                controller: _otpController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'OTP Code',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.lock),
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : (_verificationId == null ? _sendCode : _verifyOtp),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            foregroundColor: Colors.white,
          ),
          child: _isLoading 
              ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
              : Text(_verificationId == null ? 'Send Code' : 'Verify'),
        ),
      ],
    );
  }
}
