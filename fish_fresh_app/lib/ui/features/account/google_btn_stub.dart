import 'package:flutter/material.dart';

import 'google_logo.dart';

/// Android/iOS/desktop: custom button that opens the native Google picker.
Widget buildGoogleButton({
  required bool isLogin,
  required bool isLoading,
  required VoidCallback onPressed,
  bool dark = false,
}) {
  // Google's own light / dark button colours.
  final bg = dark ? const Color(0xFF131314) : Colors.white;
  final fg = dark ? const Color(0xFFE3E3E3) : const Color(0xFF3C4043);
  final border = dark ? const Color(0xFF8E918F) : Colors.grey.shade300;
  return SizedBox(
    width: double.infinity,
    height: 52,
    child: OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: fg,
        side: BorderSide(color: border, width: 1.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 1,
      ),
      child: isLoading
          ? const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.2,
                color: Color(0xFF4285F4),
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const GoogleLogo(size: 22),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    isLogin ? 'Continue with Google' : 'Sign up with Google',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: fg,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
              ],
            ),
    ),
  );
}
