import 'dart:async';

import 'package:flutter/material.dart';

enum ToastKind { error, success, info }

/// A rounded pill that slides down from the top of the screen, stays for a
/// few seconds, then slides away. Tap it or swipe it up to close it early.
/// Only one is shown at a time; a new one replaces the old.
void showTopToast(
  BuildContext context,
  String message, {
  ToastKind kind = ToastKind.info,
  IconData? icon,
  Widget? leading,
  Duration duration = const Duration(milliseconds: 3200),
}) {
  final overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) return;
  if (kind == ToastKind.error) message = friendlyError(message);
  _TopToastHost.current?.dismiss(immediately: true);
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _TopToast(
      message: message,
      kind: kind,
      icon: icon ?? _iconFor(kind, message),
      leading: leading,
      duration: duration,
      onGone: () {
        if (entry.mounted) entry.remove();
      },
    ),
  );
  overlay.insert(entry);
}

/// Error toast from an exception, in plain words.
void showErrorToast(BuildContext context, Object error) =>
    showTopToast(context, friendlyError(error), kind: ToastKind.error);

/// Turns low-level network errors (e.g. "ClientException: Failed to fetch,
/// uri=...") into a sentence people understand; other messages lose the
/// "Exception: " prefix.
String friendlyError(Object error) {
  final raw = '$error';
  final m = raw.toLowerCase();
  if (m.contains('timeoutexception') || m.contains('timed out')) {
    return 'The server is taking too long to answer. Please try again.';
  }
  if (m.contains('failed to fetch') ||
      m.contains('clientexception') ||
      m.contains('socketexception') ||
      m.contains('xmlhttprequest') ||
      m.contains('connection refused') ||
      m.contains('connection closed') ||
      m.contains('network is unreachable') ||
      m.contains('failed host lookup')) {
    return "Can't reach the server right now. It may be starting up. "
        'Please try again in a few seconds.';
  }
  return raw.replaceAll('Exception: ', '').trim();
}

IconData _iconFor(ToastKind kind, String message) {
  final m = message.toLowerCase();
  if (kind == ToastKind.error &&
      (m.contains('internet') ||
          m.contains('connection') ||
          m.contains('reach the server') ||
          m.contains('network'))) {
    return Icons.wifi_off_rounded;
  }
  return switch (kind) {
    ToastKind.error => Icons.error_outline_rounded,
    ToastKind.success => Icons.check_circle_rounded,
    ToastKind.info => Icons.info_outline_rounded,
  };
}

class _TopToast extends StatefulWidget {
  final String message;
  final ToastKind kind;
  final IconData icon;
  final Widget? leading;
  final Duration duration;
  final VoidCallback onGone;

  const _TopToast({
    required this.message,
    required this.kind,
    required this.icon,
    required this.leading,
    required this.duration,
    required this.onGone,
  });

  @override
  State<_TopToast> createState() => _TopToastHost();
}

class _TopToastHost extends State<_TopToast>
    with SingleTickerProviderStateMixin {
  static _TopToastHost? current;

  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
    reverseDuration: const Duration(milliseconds: 260),
  );
  Timer? _timer;
  bool _closing = false;

  @override
  void initState() {
    super.initState();
    current = this;
    _timer = Timer(widget.duration, dismiss);
  }

  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.of(context).disableAnimations) {
      _c.duration = Duration.zero;
      _c.reverseDuration = Duration.zero;
    }
    _c.forward();
  }

  void dismiss({bool immediately = false}) {
    if (_closing) return;
    _closing = true;
    _timer?.cancel();
    if (current == this) current = null;
    if (immediately || !mounted) {
      widget.onGone();
      return;
    }
    _c.reverse().whenComplete(widget.onGone);
  }

  @override
  void dispose() {
    _timer?.cancel();
    if (current == this) current = null;
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Light mode: strong colours with white text. Dark mode: lighter colours
    // with black text.
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bg = switch (widget.kind) {
      ToastKind.error =>
        dark ? const Color(0xFFFF6B85) : const Color(0xFFF2294E),
      ToastKind.success =>
        dark ? const Color(0xFF4ADE80) : const Color(0xFF16A34A),
      ToastKind.info =>
        dark ? const Color(0xFFE5E7EB) : const Color(0xFF1F2937),
    };
    final fg = dark ? Colors.black : Colors.white;
    final slide = Tween(begin: const Offset(0, -1.6), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _c,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeInCubic,
      ),
    );
    final top = MediaQuery.of(context).padding.top + 10;

    return Positioned(
      top: top,
      left: 16,
      right: 16,
      child: SafeArea(
        top: false,
        bottom: false,
        child: Center(
          child: SlideTransition(
            position: slide,
            child: FadeTransition(
              opacity: CurvedAnimation(
                parent: _c,
                curve: const Interval(0, 0.6),
              ),
              child: GestureDetector(
                onTap: dismiss,
                onVerticalDragEnd: (d) {
                  if ((d.primaryVelocity ?? 0) < 0) dismiss();
                },
                child: Material(
                  color: Colors.transparent,
                  child: Semantics(
                    liveRegion: true,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 13,
                        ),
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: bg.withValues(alpha: 0.35),
                              blurRadius: 18,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            widget.leading ??
                                Icon(widget.icon, color: fg, size: 22),
                            const SizedBox(width: 10),
                            Flexible(
                              child: Text(
                                widget.message,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: fg,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  height: 1.25,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
