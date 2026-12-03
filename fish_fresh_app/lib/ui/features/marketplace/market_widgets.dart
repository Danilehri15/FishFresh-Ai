import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../data/models/market_models.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/theme.dart';
import '../../core/top_toast.dart';

const Color goldColor = Color(0xFFB8860B);

String timeAgo(DateTime? t) {
  if (t == null) return '';
  final d = DateTime.now().difference(t);
  if (d.inMinutes < 1) return 'just now';
  if (d.inMinutes < 60) return '${d.inMinutes} min ago';
  if (d.inHours < 24) return '${d.inHours} h ago';
  return '${d.inDays} d ago';
}

String formatKg(double kg) =>
    kg == kg.roundToDouble() ? kg.toStringAsFixed(0) : kg.toStringAsFixed(1);

// ------------------------------------------------------------------ contact

/// 0300 1234567 -> 923001234567 (WhatsApp wants the international form).
String _intl(String phone) {
  var digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
  if (digits.startsWith('0')) digits = '92${digits.substring(1)}';
  return digits;
}

/// Call: Android opens the phone app with the number filled in; the website
/// shows the number in a dialog (with Copy). WhatsApp opens WhatsApp (the app
/// on phones, WhatsApp Web / desktop on computers) with a ready message.
/// Starter shops have placeholder numbers, so they are never dialled.
Future<void> contactVendor(
  BuildContext context, {
  required String phone,
  required bool isDemo,
  required bool whatsapp,
  required String message,
  String name = '',
}) async {
  if (isDemo) {
    await _infoDialog(
      context,
      icon: Icons.phone_disabled,
      title: name.isEmpty ? 'Not available yet' : name,
      body:
          'This shop is not taking calls or WhatsApp messages through Fish Fresh yet.',
    );
    return;
  }
  if (whatsapp) {
    final uri = Uri.parse(
      'https://wa.me/${_intl(phone)}?text=${Uri.encodeComponent(message)}',
    );
    if (!await _launch(uri) && context.mounted) {
      await showNumberDialog(
        context,
        phone: phone,
        name: name,
        note: 'Could not open WhatsApp.',
      );
    }
    return;
  }
  if (kIsWeb) {
    await showNumberDialog(context, phone: phone, name: name);
    return;
  }
  final tel = Uri(
    scheme: 'tel',
    path: phone.replaceAll(RegExp(r'[^0-9+]'), ''),
  );
  if (!await _launch(tel) && context.mounted) {
    await showNumberDialog(
      context,
      phone: phone,
      name: name,
      note: 'Could not open the phone app.',
    );
  }
}

Future<bool> _launch(Uri uri) async {
  try {
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    return false;
  }
}

/// The seller's number, large and copyable.
Future<void> showNumberDialog(
  BuildContext context, {
  required String phone,
  String name = '',
  String? note,
}) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      icon: Icon(Icons.call, size: 36, color: ctx.accentColor),
      title: Text(name.isEmpty ? 'Call the seller' : 'Call $name'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (note != null) ...[
            Text(note, style: TextStyle(fontSize: 12, color: ctx.mutedText)),
            const SizedBox(height: 8),
          ],
          SelectableText(
            phone,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
              color: ctx.headingColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Call this number from your phone.',
            style: TextStyle(fontSize: 12, color: ctx.mutedText),
          ),
        ],
      ),
      actions: [
        TextButton.icon(
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: phone));
            if (ctx.mounted) {
              Navigator.pop(ctx);
              showTopToast(context, 'Copied $phone', kind: ToastKind.success, icon: Icons.copy_rounded);
            }
          },
          icon: const Icon(Icons.copy, size: 18),
          label: const Text('Copy number'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Close'),
        ),
      ],
    ),
  );
}

Future<void> _infoDialog(
  BuildContext context, {
  required IconData icon,
  required String title,
  required String body,
}) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      icon: Icon(icon, size: 36, color: ctx.mutedText),
      title: Text(title),
      content: Text(body),
      actions: [
        FilledButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}

class ContactButtons extends StatelessWidget {
  final String phone;
  final bool whatsapp;
  final bool isDemo;
  final String message;
  final String name; // shown in the call dialog

  const ContactButtons({
    super.key,
    required this.phone,
    required this.whatsapp,
    required this.isDemo,
    required this.message,
    this.name = '',
  });

  @override
  Widget build(BuildContext context) {
    void contact(bool viaWhatsApp) => contactVendor(
      context,
      phone: phone,
      isDemo: isDemo,
      whatsapp: viaWhatsApp,
      message: message,
      name: name,
    );
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              side: BorderSide(color: context.accentColor),
            ),
            icon: Icon(Icons.call, color: context.accentColor),
            label: Text(
              'Call',
              style: TextStyle(
                color: context.accentColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            onPressed: () => contact(false),
          ),
        ),
        if (whatsapp) ...[
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1FA855),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: const Icon(Icons.chat),
              label: const Text(
                'WhatsApp',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              onPressed: () => contact(true),
            ),
          ),
        ],
      ],
    );
  }
}

// ------------------------------------------------------------------ badges

class _Chip extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;
  final bool outlined;

  const _Chip(this.icon, this.text, this.color, {this.outlined = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: outlined
            ? Colors.transparent
            : color.withValues(alpha: context.isDark ? 0.22 : 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withValues(alpha: outlined ? 0.6 : 0.35),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Color freshColor(BuildContext c) =>
    c.isDark ? const Color(0xFF66BB6A) : AppTheme.freshGreen;
Color spoiledColor(BuildContext c) =>
    c.isDark ? const Color(0xFFEF5350) : AppTheme.spoiledRed;

class AiBadge extends StatelessWidget {
  final AiCheck? check;
  const AiBadge(this.check, {super.key});

  @override
  Widget build(BuildContext context) {
    final c = check;
    if (c == null) {
      return _Chip(
        Icons.help_outline,
        'Not AI-checked',
        context.mutedText,
        outlined: true,
      );
    }
    if (!c.isVerified) {
      return _Chip(Icons.block, 'AI: no fish found', context.mutedText);
    }
    if (c.isFresh) {
      return _Chip(
        Icons.verified,
        'AI Fresh ${c.freshScore.round()}%',
        freshColor(context),
      );
    }
    return _Chip(
      Icons.warning_amber_rounded,
      'AI: Spoiled',
      spoiledColor(context),
    );
  }
}

class PriceTagChip extends StatelessWidget {
  final PriceCheck? check;
  const PriceTagChip(this.check, {super.key});

  @override
  Widget build(BuildContext context) {
    final p = check;
    if (p == null) return const SizedBox.shrink();
    final color = switch (p.level) {
      'good' => freshColor(context),
      'high' =>
        context.isDark ? const Color(0xFFFFB74D) : AppTheme.warningOrange,
      _ => context.accentColor,
    };
    final icon = switch (p.level) {
      'good' => Icons.trending_down,
      'high' => Icons.trending_up,
      _ => Icons.check,
    };
    return _Chip(icon, p.label, color);
  }
}

class FeaturedRibbon extends StatelessWidget {
  const FeaturedRibbon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: goldColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star, size: 11, color: Colors.white),
          SizedBox(width: 2),
          Text(
            'Top',
            style: TextStyle(
              fontSize: 10,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class VerifiedShopIcon extends StatelessWidget {
  final double size;
  const VerifiedShopIcon({super.key, this.size = 15});

  @override
  Widget build(BuildContext context) => Tooltip(
    message: 'Approved shop',
    child: Icon(
      Icons.verified,
      size: size,
      color: context.isDark ? const Color(0xFF64B5F6) : Colors.blue,
    ),
  );
}

// ------------------------------------------------------------------ photo

class ListingPhoto extends StatelessWidget {
  final MarketListing listing;
  final BoxFit fit;
  const ListingPhoto(this.listing, {super.key, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      MarketplaceApiService.instance.photoUrl(listing),
      fit: fit,
      loadingBuilder: (_, child, progress) => progress == null
          ? child
          : Container(
              color: context.subtleFill,
              alignment: Alignment.center,
              child: const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
      errorBuilder: (_, __, ___) => Container(
        color: context.subtleFill,
        alignment: Alignment.center,
        child: Icon(Icons.set_meal, size: 36, color: context.mutedText),
      ),
    );
  }
}

// ------------------------------------------------------------------ card

class ListingCard extends StatelessWidget {
  final MarketListing listing;
  final VoidCallback onTap;
  final Widget? trailing; // seller actions on "My listings"

  const ListingCard({
    super.key,
    required this.listing,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final l = listing;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: l.featured
            ? const BorderSide(color: goldColor, width: 1.4)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  width: 104,
                  height: 104,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ListingPhoto(l),
                      if (l.featured)
                        const Positioned(
                          top: 5,
                          left: 5,
                          child: FeaturedRibbon(),
                        ),
                      if (l.status != 'active')
                        Container(
                          color: Colors.black54,
                          alignment: Alignment.center,
                          child: Text(
                            l.status.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l.speciesName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: context.textColor,
                            ),
                          ),
                        ),
                        Text(
                          'Rs. ${l.pricePerKg}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: context.headingColor,
                          ),
                        ),
                        Text(
                          ' /kg',
                          style: TextStyle(
                            fontSize: 11,
                            color: context.mutedText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          l.fromShop ? Icons.storefront : Icons.person_outline,
                          size: 14,
                          color: context.mutedText,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            l.sellerName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: context.textColor,
                            ),
                          ),
                        ),
                        if (l.fromShop) ...[
                          const SizedBox(width: 3),
                          const VerifiedShopIcon(size: 13),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${l.area.isEmpty ? '' : '${l.area}, '}${l.city} · ${formatKg(l.quantityKg)} kg · ${timeAgo(l.createdAt)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, color: context.mutedText),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        AiBadge(l.aiCheck),
                        PriceTagChip(l.priceCheck),
                      ],
                    ),
                    if (trailing != null) ...[
                      const SizedBox(height: 6),
                      trailing!,
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Small headline + body block used on empty states.
class MarketEmpty extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final Widget? action;

  const MarketEmpty({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.action,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
    child: Column(
      children: [
        Icon(icon, size: 52, color: context.mutedText),
        const SizedBox(height: 10),
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: context.textColor,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          body,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13, color: context.mutedText),
        ),
        if (action != null) ...[const SizedBox(height: 14), action!],
      ],
    ),
  );
}
