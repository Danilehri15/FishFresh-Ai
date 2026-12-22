import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import '../../../data/repositories/app_provider.dart';
import '../../../data/services/google_auth_service.dart';
import '../../core/theme.dart';
import '../../core/theme_controller.dart';
import '../../core/ui_kit.dart';
import '../admin/admin_login_view.dart';
import '../scan/result_view.dart' show heroGradient;
import '../scan/scan_tile.dart';
import 'google_btn.dart';
import 'google_logo.dart';
import '../../core/top_toast.dart';

class AccountView extends StatefulWidget {
  const AccountView({super.key});
  @override
  State<AccountView> createState() => _AccountViewState();
}

class _AccountViewState extends State<AccountView> {
  bool _isLogin = true;
  bool _isLoading = false;
  bool _showAllScans = false;
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();

  Future<void> _submit(AppStateProvider appState) async {
    if (!_isLogin && _nameCtrl.text.trim().isEmpty) {
      showTopToast(context, 'Please enter your full name.',
          kind: ToastKind.error);
      return;
    }
    if (_emailCtrl.text.trim().isEmpty) {
      showTopToast(context, 'Please enter your email.', kind: ToastKind.error);
      return;
    }
    if (_passCtrl.text.isEmpty) {
      showTopToast(context, 'Please enter your password.',
          kind: ToastKind.error);
      return;
    }

    setState(() => _isLoading = true);

    String? error;
    if (_isLogin) {
      error = await appState.login(_emailCtrl.text, _passCtrl.text);
    } else {
      error = await appState.register(
        _emailCtrl.text,
        _passCtrl.text,
        _nameCtrl.text,
      );
    }

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (error != null) {
      showTopToast(context, error, kind: ToastKind.error);
    }
  }

  StreamSubscription<GoogleSignInAuthenticationEvent>? _googleSub;
  bool _googleReady = false;

  @override
  void initState() {
    super.initState();
    _initGoogle();
  }

  Future<void> _initGoogle() async {
    try {
      await GoogleAuthService.ensureInitialized();
      // Every successful Google sign-in (web rendered button OR mobile picker)
      // arrives here -> backend verifies token & creates / logs in the user.
      _googleSub = GoogleAuthService.authenticationEvents.listen(
        (event) {
          if (event is GoogleSignInAuthenticationEventSignIn &&
              !GoogleAuthService.adminMode) {
            _completeGoogleLogin(event.user);
          }
        },
        onError: (Object e) => _showGoogleError(e),
      );
    } catch (e) {
      debugPrint('[GoogleAuth] Initialize error: $e');
    }
    if (mounted) setState(() => _googleReady = true);
  }

  @override
  void dispose() {
    _googleSub?.cancel();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  /// Mobile/desktop only — on web Google's own button starts the flow.
  Future<void> _onGoogleButtonPressed() async {
    setState(() => _isLoading = true);
    try {
      final account = await GoogleAuthService.signIn();
      // Success is handled by the authenticationEvents listener.
      if (account == null && mounted) setState(() => _isLoading = false);
    } catch (e) {
      _showGoogleError(e);
    }
  }

  Future<void> _completeGoogleLogin(GoogleSignInAccount account) async {
    if (!mounted) return;
    final appState = context.read<AppStateProvider>();
    if (appState.isLoggedIn) return;
    setState(() => _isLoading = true);

    final error = await appState.loginWithGoogle(
      email: account.email,
      name: account.displayName ?? account.email.split('@')[0],
      googleId: account.id,
      photoUrl: account.photoUrl,
      idToken: account.authentication.idToken,
    );

    if (!mounted) return;
    setState(() => _isLoading = false);
    if (error != null) {
      await GoogleAuthService.signOut();
      if (!mounted) return;
      showTopToast(context, error, kind: ToastKind.error);
      return;
    }
    showTopToast(
      context,
      'Welcome ${account.displayName ?? account.email}!',
      kind: ToastKind.success,
      leading: Container(
        padding: const EdgeInsets.all(3),
        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        child: const GoogleLogo(size: 16),
      ),
    );
  }

  void _showGoogleError(Object e) {
    debugPrint('[GoogleAuth] Google Sign-In error: $e');
    if (!mounted) return;
    setState(() => _isLoading = false);
    final msg = e is GoogleSignInException
        ? (e.description ?? e.code.name)
        : e.toString().replaceAll('Exception: ', '');
    showTopToast(context, 'Google Sign-In failed: $msg', kind: ToastKind.error);
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppStateProvider>();
    context.watch<ThemeController>(); // recolour when dark mode flips

    if (!appState.isLoggedIn) {
      return _buildAuthScreen(appState);
    }
    return _buildProfileScreen(appState);
  }

  Widget _buildAuthScreen(AppStateProvider appState) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
          children: [
            MaxWidth(
              width: 460,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Rise(
                    child: Container(
                      height: 168,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        gradient: heroGradient,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            right: -10,
                            bottom: 8,
                            child: Image.asset(
                              'assets/branding/hero_fish.png',
                              width: 158,
                              excludeFromSemantics: true,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(22),
                            child: Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                _isLogin ? 'Welcome\nback' : 'Join\nFish Fresh',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  height: 1.15,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.7,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Rise(index: 1, child: _authForm(appState)),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => setState(() => _isLogin = !_isLogin),
                    child: Text(
                      _isLogin
                          ? 'New here? Create an account'
                          : 'Already have an account? Log in',
                    ),
                  ),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      foregroundColor: context.mutedText,
                    ),
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const AdminLoginView()),
                    ),
                    icon: const Icon(
                      Icons.admin_panel_settings_outlined,
                      size: 20,
                    ),
                    label: const Text('Admin'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _authForm(AppStateProvider appState) {
    return SoftCard(
      padding: const EdgeInsets.all(18),
      child: AutofillGroup(
        child: Column(
          children: [
            // New users are registered on their first Google sign-in.
            buildGoogleButton(
              isLogin: _isLogin,
              isLoading: _isLoading || !_googleReady,
              onPressed: _onGoogleButtonPressed,
              dark: context.isDark,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Text(
                      'or',
                      style: TextStyle(fontSize: 13, color: context.mutedText),
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
            ),
            AnimatedSize(
              duration: MediaQuery.of(context).disableAnimations
                  ? Duration.zero
                  : const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              child: _isLogin
                  ? const SizedBox(width: double.infinity)
                  : Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: TextField(
                        controller: _nameCtrl,
                        textCapitalization: TextCapitalization.words,
                        autofillHints: const [AutofillHints.name],
                        decoration: const InputDecoration(
                          hintText: 'Full name',
                          prefixIcon: Icon(Icons.person_outline_rounded),
                        ),
                      ),
                    ),
            ),
            TextField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              decoration: const InputDecoration(
                hintText: 'Email',
                prefixIcon: Icon(Icons.mail_outline_rounded),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passCtrl,
              obscureText: true,
              autofillHints: const [AutofillHints.password],
              onSubmitted: (_) => _isLoading ? null : _submit(appState),
              decoration: const InputDecoration(
                hintText: 'Password',
                prefixIcon: Icon(Icons.lock_outline_rounded),
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : () => _submit(appState),
                child: _isLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2.4),
                      )
                    : Text(_isLogin ? 'Log in' : 'Create account'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileScreen(AppStateProvider appState) {
    final isPremium = appState.subscription?.isPremium == true;
    final scans = appState.scanHistory;
    final shown = _showAllScans ? scans : scans.take(6).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Account'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Log out',
            onPressed: appState.logout,
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: appState.refreshData,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(18, 6, 18, 90),
          children: [
            MaxWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Rise(child: _profileCard(appState, isPremium)),
                  if (!isPremium) ...[
                    const SizedBox(height: 12),
                    Rise(index: 1, child: _premiumRow(appState)),
                  ],
                  const SizedBox(height: 26),
                  Rise(
                    index: 2,
                    child: Column(
                      children: [
                        SectionTitle(
                          'My scans',
                          trailing: scans.isEmpty
                              ? null
                              : Text(
                                  '${scans.length}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: context.mutedText,
                                  ),
                                ),
                        ),
                        SoftCard(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: scans.isEmpty
                              ? Padding(
                                  padding: const EdgeInsets.all(26),
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        'assets/branding/hero_fish.png',
                                        width: 92,
                                        excludeFromSemantics: true,
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        'No scans yet',
                                        style: TextStyle(
                                          fontSize: 14.5,
                                          color: context.mutedText,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : Column(
                                  children: [
                                    for (final scan in shown)
                                      ScanTile(scan, showDay: true),
                                    if (scans.length > 6)
                                      TextButton(
                                        onPressed: () => setState(
                                          () => _showAllScans = !_showAllScans,
                                        ),
                                        child: Text(
                                          _showAllScans
                                              ? 'Show less'
                                              : 'Show all ${scans.length}',
                                        ),
                                      ),
                                  ],
                                ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileCard(AppStateProvider appState, bool isPremium) {
    final name = appState.userName;
    final days = appState.subscription?.daysRemaining;
    return SoftCard(
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 64,
                height: 64,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: heroGradient,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Text(
                  name.isNotEmpty ? name[0].toUpperCase() : 'U',
                  style: const TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              if (appState.isGoogleUser)
                Positioned(
                  right: -4,
                  bottom: -4,
                  child: Tooltip(
                    message: 'Signed in with Google',
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: context.surfaceColor,
                          width: 2,
                        ),
                      ),
                      child: const GoogleLogo(size: 14),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: context.headingColor,
                  ),
                ),
                if (appState.userEmail.isNotEmpty)
                  Text(
                    appState.userEmail,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: context.mutedText),
                  ),
                const SizedBox(height: 8),
                Pill(
                  !isPremium
                      ? 'Free plan'
                      : days == null
                      ? 'Premium'
                      : 'Premium, $days days left',
                  isPremium ? context.amberTone : context.tealTone,
                  icon: isPremium ? Icons.workspace_premium_rounded : null,
                  fontSize: 12,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _premiumRow(AppStateProvider appState) {
    final tone = context.amberTone;
    return SoftCard(
      color: tone.bg,
      padding: const EdgeInsets.all(16),
      onTap: () => _choosePayment(appState),
      child: Row(
        children: [
          Icon(Icons.workspace_premium_rounded, color: tone.fg, size: 30),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Go Premium',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: context.headingColor,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  'Unlimited scans',
                  style: TextStyle(fontSize: 13.5, color: tone.fg),
                ),
              ],
            ),
          ),
          Text(
            'Rs 999 / month',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: tone.fg,
            ),
          ),
        ],
      ),
    );
  }

  void _choosePayment(AppStateProvider appState) {
    Future<void> pay(BuildContext sheet, String method) async {
      Navigator.pop(sheet);
      final ok = await appState.upgradeTier(method);
      if (!mounted) return;
      showTopToast(
        context,
        ok ? 'You are now Premium.' : 'Upgrade failed. Please try again.',
        kind: ok ? ToastKind.success : ToastKind.error,
        icon: ok ? Icons.workspace_premium_rounded : null,
      );
    }

    showModalBottomSheet<void>(
      context: context,
      builder: (sheet) {
        Widget option(IconData icon, Tone tone, String method) => SoftCard(
          margin: const EdgeInsets.only(bottom: 10),
          color: sheet.subtleFill,
          onTap: () => pay(sheet, method),
          child: Row(
            children: [
              IconTile(icon, tone, size: 44),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  method,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: sheet.textColor,
                  ),
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: sheet.mutedText),
            ],
          ),
        );
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
            child: MaxWidth(
              width: 480,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionTitle('Pay with'),
                  option(
                    Icons.phone_android_rounded,
                    sheet.freshTone,
                    'Easypaisa',
                  ),
                  option(
                    Icons.credit_card_rounded,
                    sheet.blueTone,
                    'Credit Card',
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
