import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;
import '../data/auth_repository.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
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

  Future<void> _verifyPhone() async {
    setState(() => _isLoading = true);
    try {
      await ref.read(authRepositoryProvider).verifyPhoneNumber(
            phoneNumber: _phoneController.text.trim(),
            verificationCompleted: (credential) async {
              await ref.read(authRepositoryProvider).signInWithCredential(credential);
            },
            verificationFailed: (e) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message ?? 'Verification failed')));
              setState(() => _isLoading = false);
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

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(_isSignUp ? 'Create Account' : 'ShopMate Login')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 60),
          Center(
            child: Image.asset(
              'assets/images/brand_logo.png',
              height: 120,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _isSignUp ? 'Create Account' : 'Welcome to ShopMate',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: const Color(0xFF2E7D32),
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
            const Text(
              'Hyperlocal groceries at Kaduna market prices.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 32),
            
            // Toggle between Phone and Email
            if (!_isSignUp && _verificationId == null)
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: true, label: Text('Phone'), icon: Icon(Icons.phone_iphone)),
                  ButtonSegment(value: false, label: Text('Email'), icon: Icon(Icons.email_outlined)),
                ],
                selected: {_isPhoneMode},
                onSelectionChanged: (value) => setState(() => _isPhoneMode = value.first),
                style: SegmentedButton.styleFrom(
                  selectedBackgroundColor: const Color(0xFF2E7D32),
                  selectedForegroundColor: Colors.white,
                ),
              ),
            
            const SizedBox(height: 32),

            if (_isPhoneMode && !_isSignUp) ..._buildPhoneFields()
            else ..._buildEmailFields(),

            const SizedBox(height: 24),
            
            if (_verificationId == null)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(_isSignUp ? 'Already have an account?' : 'New to ShopMate?'),
                  TextButton(
                    onPressed: () => setState(() {
                      _isSignUp = !_isSignUp;
                      if (_isSignUp) _isPhoneMode = false; // Sign up currently via email
                    }),
                    child: Text(_isSignUp ? 'Login' : 'Sign Up'),
                  ),
                ],
              ),
            
            const SizedBox(height: 40),
            const Divider(),
            const Text(
              'By continuing, you agree to our Terms of Service and Privacy Policy.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey),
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
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            prefixIcon: const Icon(Icons.phone),
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: _isLoading ? null : _verifyPhone,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('Send Verification Code', style: TextStyle(color: Colors.white)),
        ),
      ];
    } else {
      return [
        TextField(
          controller: _otpController,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'Verification Code',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            prefixIcon: const Icon(Icons.lock),
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: _isLoading ? null : _signInWithOtp,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('Verify & Login', style: TextStyle(color: Colors.white)),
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
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          prefixIcon: const Icon(Icons.email),
        ),
      ),
      const SizedBox(height: 16),
      TextField(
        controller: _passwordController,
        obscureText: true,
        decoration: InputDecoration(
          labelText: 'Password',
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          prefixIcon: const Icon(Icons.lock_outline),
        ),
      ),
      const SizedBox(height: 16),
      ElevatedButton(
        onPressed: _isLoading ? null : _signInWithEmail,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2E7D32),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: _isLoading 
          ? const CircularProgressIndicator(color: Colors.white) 
          : Text(_isSignUp ? 'Create Account' : 'Login with Email', style: const TextStyle(color: Colors.white)),
      ),
    ];
  }
}
