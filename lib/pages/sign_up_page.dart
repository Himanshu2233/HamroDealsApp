import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  static const _navy = Color(0xFF13233B);
  static const _blue = Color(0xFF2563EB);
  static const _muted = Color(0xFF637187);
  static const _placeholder = Color(0xFF8994A6);
  static const _border = Color(0xFFE4E9F0);

  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 58,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    SvgPicture.asset('assets/images/login_brand_mark.svg'),
                    const SizedBox(width: 7),
                    const Text.rich(
                      TextSpan(
                        text: 'Hamro',
                        children: [
                          TextSpan(
                            text: 'Deal',
                            style: TextStyle(color: _blue),
                          ),
                        ],
                      ),
                      style: TextStyle(
                        color: _navy,
                        fontSize: 23,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 44,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          onPressed: () {
                            Navigator.of(context)
                                .popUntil((route) => route.isFirst);
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: _muted,
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(0, 44),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                'assets/images/login_arrow_left.svg',
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Back to marketplace',
                                style: TextStyle(fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'Join your local marketplace.',
                          style: TextStyle(
                            color: _navy,
                            fontSize: 28,
                            height: 1.25,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Create an account to buy, sell and connect with '
                          'people nearby.',
                          style: TextStyle(
                            color: _muted,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),
                        _buildField(
                          label: 'Full name',
                          hint: 'Enter your full name',
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 18),
                        _buildField(
                          label: 'Email address',
                          hint: 'you@example.com',
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 18),
                        _buildField(
                          label: 'Password',
                          hint: 'Create a password',
                          obscureText: _obscurePassword,
                          textInputAction: TextInputAction.done,
                          suffixIcon: IconButton(
                            tooltip: _obscurePassword
                                ? 'Show password'
                                : 'Hide password',
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            icon: SvgPicture.asset(
                              'assets/images/login_eye.svg',
                            ),
                          ),
                        ),
                        const SizedBox(height: 7),
                        const Text(
                          'Use at least 8 characters, including a letter and '
                          'a number.',
                          style: TextStyle(
                            color: _muted,
                            fontSize: 12,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text.rich(
                          TextSpan(
                            text: 'By creating an account, you agree to our ',
                            children: [
                              TextSpan(
                                text: 'Terms of use',
                                style: TextStyle(color: _blue),
                              ),
                              TextSpan(text: ' and '),
                              TextSpan(
                                text: 'Privacy policy',
                                style: TextStyle(color: _blue),
                              ),
                              TextSpan(text: '.'),
                            ],
                          ),
                          style: TextStyle(
                            color: _muted,
                            fontSize: 12,
                            height: 1.7,
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          height: 48,
                          child: FilledButton(
                            onPressed: () => _showNotice(
                              context,
                              'Account creation is not connected yet.',
                            ),
                            style: FilledButton.styleFrom(
                              backgroundColor: _blue,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'Create account',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Center(
                          child: TextButton(
                            onPressed: () => Navigator.of(context).maybePop(),
                            style: TextButton.styleFrom(
                              foregroundColor: _muted,
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(0, 20),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              textStyle: const TextStyle(fontSize: 13),
                            ),
                            child: const Text.rich(
                              TextSpan(
                                text: 'Already have an account? ',
                                children: [
                                  TextSpan(
                                    text: 'Login',
                                    style: TextStyle(
                                      color: _blue,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF6F8FB),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SvgPicture.asset('assets/images/signup_lock.svg'),
                              const SizedBox(width: 9),
                              const Expanded(
                                child: Text(
                                  'Your account email isn’t shown on your '
                                  'public profile.',
                                  style: TextStyle(
                                    color: _muted,
                                    fontSize: 12,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildFooterLink('Help center'),
                      const SizedBox(width: 20),
                      _buildFooterLink('Privacy policy'),
                      const SizedBox(width: 20),
                      _buildFooterLink('Terms of use'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '© 2026 HamroDeal. Made for Nepal.',
                    style: TextStyle(color: _placeholder, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required String label,
    required String hint,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: _navy,
            fontSize: 13,
            height: 1.5,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 7),
        SizedBox(
          height: 48,
          child: TextField(
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            obscureText: obscureText,
            cursorColor: _blue,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: _placeholder, fontSize: 16),
              contentPadding: const EdgeInsets.symmetric(horizontal: 14),
              suffixIcon: suffixIcon,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: _border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: _blue),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooterLink(String label) {
    return Text(label, style: const TextStyle(color: _muted, fontSize: 12));
  }

  void _showNotice(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
