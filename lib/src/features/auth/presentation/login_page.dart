import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:shopmate/src/core/theme/app_colors.dart';
import '../data/auth_repository.dart';


class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  String? _verificationId;
  bool _isLoading = false;
  bool _isPhoneMode = true;
  bool _isSignUp = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
    setState(() => _isLoading = false);
  }

  Future<void> _verifyPhone() async {
    setState(() => _isLoading = true);
    try {
      await ref.read(authRepositoryProvider).verifyPhoneNumber(
            phoneNumber: _phoneController.text.trim(),
            verificationCompleted: (credential) async {
              await ref.read(authRepositoryProvider).signInWithCredential(credential);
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

  Future<void> _signInWithOtp() async {
    if (_verificationId == null) return;
    setState(() => _isLoading = true);
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: _otpController.text.trim(),
      );
      await ref.read(authRepositoryProvider).signInWithCredential(credential);
    } catch (e) {
      _showError(e.toString());
    }
  }

  Future<void> _signInWithEmail() async {
    setState(() => _isLoading = true);
    try {
      if (_isSignUp) {
        await ref.read(authRepositoryProvider).createUserWithEmailAndPassword(
          _emailController.text.trim(),
          _passwordController.text.trim(),
        );
      } else {
        await ref.read(authRepositoryProvider).signInWithEmailAndPassword(
          _emailController.text.trim(),
          _passwordController.text.trim(),
        );
      }
    } catch (e) {
      _showError(e.toString());
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text(_isSignUp ? 'Create Account' : 'ShopMate Login'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: AppSpacing.xl),
            Center(
              child: Image.asset(
                'assets/images/brand_logo.png',
                height: 120,
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            Text(
              _isSignUp ? 'Create Account' : 'Welcome to ShopMate',
              textAlign: TextAlign.center,
              style: AppTextStyles.h2.copyWith(
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(height: AppSpacing.s),
            Text(
              'Hyperlocal groceries at Kaduna market prices.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.mediumGray,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Toggle between Phone and Email
            if (!_isSignUp && _verificationId == null)
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(
                    value: true,
                    label: Text('Phone'),
                    icon: Icon(Icons.phone_iphone),
                  ),
                  ButtonSegment(
                    value: false,
                    label: Text('Email'),
                    icon: Icon(Icons.email_outlined),
                  ),
                ],
                selected: {_isPhoneMode},
                onSelectionChanged: (value) => setState(() => _isPhoneMode = value.first),
                style: SegmentedButton.styleFrom(
                  selectedBackgroundColor: AppColors.primaryGreen,
                  selectedForegroundColor: AppColors.white,
                ),
              ),

            const SizedBox(height: AppSpacing.xl),

            if (_isPhoneMode && !_isSignUp) ..._buildPhoneFields()
            else ..._buildEmailFields(),

            const SizedBox(height: AppSpacing.l),

            if (_verificationId == null)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _isSignUp ? 'Already have an account?' : 'New to ShopMate?',
                    style: AppTextStyles.bodyMedium,
                  ),
                  TextButton(
                    onPressed: () => setState(() {
                      _isSignUp = !_isSignUp;
                      if (_isSignUp) _isPhoneMode = false;
                    }),
                    child: Text(_isSignUp ? 'Login' : 'Sign Up'),
                  ),
                ],
              ),

            const SizedBox(height: AppSpacing.xxl),
            const Divider(),
            Text(
              'By continuing, you agree to our Terms of Service and Privacy Policy.',
              textAlign: TextAlign.center,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.mediumGray,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildPhoneFields() {
    if (_verificationId == null) {
      return [
        TextField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: 'Phone Number (+234...)',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppBorderRadius.large),
            ),
            prefixIcon: const Icon(Icons.phone),
          ),
        ),
        const SizedBox(height: AppSpacing.m),
        ElevatedButton(
          onPressed: _isLoading ? null : _verifyPhone,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryGreen,
            foregroundColor: AppColors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppBorderRadius.large),
            ),
          ),
          child: _isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.white,
                  ),
                )
              : const Text('Send Verification Code'),
        ),
      ];
    } else {
      return [
        TextField(
          controller: _otpController,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'Verification Code',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppBorderRadius.large),
            ),
            prefixIcon: const Icon(Icons.lock),
          ),
        ),
        const SizedBox(height: AppSpacing.m),
        ElevatedButton(
          onPressed: _isLoading ? null : _signInWithOtp,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryGreen,
            foregroundColor: AppColors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppBorderRadius.large),
            ),
          ),
          child: _isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.white,
                  ),
                )
              : const Text('Verify & Login'),
        ),
        TextButton(
          onPressed: () => setState(() => _verificationId = null),
          child: const Text('Change Phone Number'),
        ),
      ];
    }
  }

  List<Widget> _buildEmailFields() {
    return [
      TextField(
        controller: _emailController,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          labelText: 'Email Address',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppBorderRadius.large),
          ),
          prefixIcon: const Icon(Icons.email),
        ),
      ),
      const SizedBox(height: AppSpacing.m),
      TextField(
        controller: _passwordController,
        obscureText: true,
        decoration: InputDecoration(
          labelText: 'Password',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppBorderRadius.large),
          ),
          prefixIcon: const Icon(Icons.lock_outline),
        ),
      ),
      const SizedBox(height: AppSpacing.m),
      ElevatedButton(
        onPressed: _isLoading ? null : _signInWithEmail,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryGreen,
          foregroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppBorderRadius.large),
          ),
        ),
        child: _isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.white,
                ),
              )
            : Text(_isSignUp ? 'Create Account' : 'Login with Email'),
      ),
    ];
  }
}
