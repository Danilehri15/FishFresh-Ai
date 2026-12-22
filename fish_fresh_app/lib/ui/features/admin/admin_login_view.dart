import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../data/services/admin_api_service.dart';
import '../../../data/services/google_auth_service.dart';
import '../../core/theme.dart';
import '../../core/ui_kit.dart';
import '../../core/theme_toggle.dart';
import '../account/google_btn.dart';
import 'admin_dashboard_view.dart';

/// Admin sign-in: Google (first sign-in also creates the admin's account)
/// or email + password. Only emails allow-listed on the server get in.
class AdminLoginView extends StatefulWidget {
  const AdminLoginView({super.key});

  @override
  State<AdminLoginView> createState() => _AdminLoginViewState();
}

class _AdminLoginViewState extends State<AdminLoginView> {
  final _api = AdminApiService.instance;
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  StreamSubscription<GoogleSignInAuthenticationEvent>? _googleSub;
  bool _loading = true;
  bool _obscure = true;
  bool _isSignUp = false;
  String? _error;
  String? _success;

  @override
  void initState() {
    super.initState();
    GoogleAuthService.adminMode = true;
    _init();
  }

  Future<void> _init() async {
    if (await _api.restoreSession()) {
      _openDashboard();
      return;
    }
    try {
      await GoogleAuthService.ensureInitialized();
      _googleSub = GoogleAuthService.authenticationEvents.listen(
        (event) {
          if (event is GoogleSignInAuthenticationEventSignIn) {
            _onGoogleUser(event.user);
          }
        },
        onError: (Object e) => _fail(
          e is GoogleSignInException ? (e.description ?? e.code.name) : '$e',
        ),
      );
    } catch (e) {
      debugPrint('[Admin] Google init error: $e');
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  void dispose() {
    GoogleAuthService.adminMode = false;
    _googleSub?.cancel();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _openDashboard() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const AdminDashboardView()),
    );
  }

  void _fail(String msg) {
    if (!mounted) return;
    setState(() {
      _loading = false;
      _error = msg;
      _success = null;
    });
  }

  void _setMode(bool signUp) {
    setState(() {
      _isSignUp = signUp;
      _error = null;
      _success = null;
    });
  }

  Future<void> _onGoogleUser(GoogleSignInAccount account) async {
    final signingUp = _isSignUp;
    setState(() {
      _loading = true;
      _error = null;
      _success = null;
    });
    final idToken = account.authentication.idToken;
    if (idToken == null) {
      _fail('Google did not return an ID token. Please try again.');
      return;
    }
    try {
      if (signingUp) {
        // Sign-up only creates the admin account; it never logs in.
        final msg = await _api.signUpWithGoogle(idToken);
        await GoogleAuthService.signOut();
        if (!mounted) return;
        setState(() {
          _loading = false;
          _isSignUp = false;
          _emailCtrl.text = account.email;
          _success = '$msg\n${account.email}';
        });
      } else {
        await _api.loginWithGoogle(idToken);
        _openDashboard();
      }
    } catch (e) {
      await GoogleAuthService.signOut();
      _fail('$e');
    }
  }

  Future<void> _onGooglePressed() async {
    setState(() {
      _loading = true;
      _error = null;
      _success = null;
    });
    try {
      final account = await GoogleAuthService.signIn();
      if (account == null) _fail('Google sign-in was cancelled.');
      // Success continues in the authenticationEvents listener.
    } catch (e) {
      _fail('$e');
    }
  }

  Future<void> _loginWithPassword() async {
    if (_emailCtrl.text.trim().isEmpty || _passCtrl.text.isEmpty) {
      _fail('Enter your admin email and password.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
      _success = null;
    });
    try {
      await _api.loginWithPassword(_emailCtrl.text, _passCtrl.text);
      _openDashboard();
    } catch (e) {
      _fail('$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin'),
        actions: const [ThemeToggleButton(), SizedBox(width: 6)],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconTile(
                      Icons.admin_panel_settings_rounded,
                      context.tealTone,
                      size: 68,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _isSignUp ? 'New admin' : 'Admin login',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 18),
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(
                          value: false,
                          label: Text('Log in'),
                        ),
                        ButtonSegment(
                          value: true,
                          label: Text('Sign up'),
                        ),
                      ],
                      selected: {_isSignUp},
                      onSelectionChanged: _loading
                          ? null
                          : (s) => _setMode(s.first),
                      showSelectedIcon: false,
                    ),
                    const SizedBox(height: 18),
                    if (_success != null) ...[
                      _banner(
                        _success!,
                        Icons.check_circle_outline,
                        AppTheme.freshGreen,
                      ),
                      const SizedBox(height: 14),
                    ],
                    // Keyed so the web's rendered Google button redraws with the new text.
                    KeyedSubtree(
                      key: ValueKey(_isSignUp),
                      child: buildGoogleButton(
                        isLogin: !_isSignUp,
                        isLoading: _loading,
                        onPressed: _onGooglePressed,
                        dark: context.isDark,
                      ),
                    ),
                    if (_isSignUp) ...[
                      const SizedBox(height: 10),
                      Text(
                        'Sign up here, then log in.',
                        style: TextStyle(
                          fontSize: 13,
                          color: context.mutedText,
                        ),
                      ),
                    ],
                    if (_isSignUp && _error != null) ...[
                      const SizedBox(height: 14),
                      _banner(
                        _error!,
                        Icons.error_outline,
                        AppTheme.spoiledRed,
                      ),
                    ],
                    if (!_isSignUp) ...[
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(child: Divider(color: context.borderColor)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              'or',
                              style: TextStyle(
                                color: context.mutedText,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          Expanded(child: Divider(color: context.borderColor)),
                        ],
                      ),
                      const SizedBox(height: 18),
                      TextField(
                        controller: _emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          hintText: 'Email',
                          prefixIcon: Icon(Icons.email_outlined),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _passCtrl,
                        obscureText: _obscure,
                        onSubmitted: (_) => _loginWithPassword(),
                        decoration: InputDecoration(
                          hintText: 'Password',
                          prefixIcon: const Icon(Icons.lock_outline),
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscure
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () =>
                                setState(() => _obscure = !_obscure),
                          ),
                        ),
                      ),
                      if (_error != null) ...[
                        const SizedBox(height: 14),
                        _banner(
                          _error!,
                          Icons.error_outline,
                          AppTheme.spoiledRed,
                        ),
                      ],
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _loading ? null : _loginWithPassword,
                          child: _loading
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.4,
                                  ),
                                )
                              : const Text('Log in'),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _banner(String text, IconData icon, Color color) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: color.withValues(alpha: 0.3)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: TextStyle(color: color, fontSize: 13)),
        ),
      ],
    ),
  );
}
