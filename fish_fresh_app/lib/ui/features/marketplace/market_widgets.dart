import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../data/models/market_models.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/theme.dart';
import '../../core/ui_kit.dart';
import '../../core/top_toast.dart';

const Color goldColor = Color(0xFFB8860B);

String timeAgo(DateTime? t) {
  if (t == null) return '';
  final d = DateTime.now().difference(t);
  if (d.inMinutes < 1) return 'just now';
  if (d.inMinutes < 60) return '${d.inMinutes} min ago';
  if (d.inHours < 24) return '${d.inHours} h ago';
  return d.inDays == 1 ? 'yesterday' : '${d.inDays} days ago';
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
      body: 'This shop does not take calls or messages yet.',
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
              showTopToast(
                context,
                'Copied $phone',
                kind: ToastKind.success,
                icon: Icons.copy_rounded,
              );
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
              minimumSize: const Size(64, 52),
              backgroundColor: context.surfaceColor,
              side: BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            icon: Icon(Icons.call_rounded, color: context.accentColor),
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
                backgroundColor: const Color(0xFF178A46),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: const Icon(Icons.chat_rounded),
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

Color freshColor(BuildContext c) => c.freshTone.fg;
Color spoiledColor(BuildContext c) => c.redTone.fg;

class AiBadge extends StatelessWidget {
  final AiCheck? check;
  const AiBadge(this.check, {super.key});

  @override
  Widget build(BuildContext context) {
    final c = check;
    final (text, tone, icon) = switch (c) {
      null => ('Not checked', context.tealTone, null),
      _ when !c.isVerified => ('No fish seen', context.tealTone, null),
      _ when c.isFresh => ('Fresh', context.freshTone, Icons.verified_rounded),
      _ => ('Spoiled', context.redTone, Icons.warning_amber_rounded),
    };
    return Pill(text, tone, icon: icon, fontSize: 11.5);
  }
}

class PriceTagChip extends StatelessWidget {
  final PriceCheck? check;
  const PriceTagChip(this.check, {super.key});

  @override
  Widget build(BuildContext context) {
    final p = check;
    if (p == null) return const SizedBox.shrink();
    final (tone, icon) = switch (p.level) {
      'good' => (context.freshTone, Icons.trending_down_rounded),
      'high' => (context.amberTone, Icons.trending_up_rounded),
      _ => (context.blueTone, null),
    };
    return Pill(p.label, tone, icon: icon, fontSize: 11.5);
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
        borderRadius: BorderRadius.circular(99),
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
    return SoftCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              width: 104,
              height: 104,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ListingPhoto(l),
                  if (l.featured)
                    const Positioned(top: 6, left: 6, child: FeaturedRibbon()),
                  if (l.status != 'active')
                    Container(
                      color: Colors.black54,
                      alignment: Alignment.center,
                      child: Text(
                        '${l.status[0].toUpperCase()}${l.status.substring(1)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 3),
                Text(
                  fishName(l.species, l.speciesName),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: context.textColor,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        l.sellerName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: context.mutedText,
                        ),
                      ),
                    ),
                    if (l.fromShop) ...[
                      const SizedBox(width: 4),
                      const VerifiedShopIcon(size: 14),
                    ],
                  ],
                ),
                const SizedBox(height: 6),
                Text.rich(
                  TextSpan(
                    text: 'Rs ${l.pricePerKg}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                      color: context.headingColor,
                    ),
                    children: [
                      TextSpan(
                        text: ' / kg',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0,
                          color: context.mutedText,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 7),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [AiBadge(l.aiCheck), PriceTagChip(l.priceCheck)],
                ),
                if (trailing != null) ...[const SizedBox(height: 6), trailing!],
              ],
            ),
          ),
        ],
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
      mainAxisSize: MainAxisSize.min,
      children: [
        IconTile(icon, context.tealTone, size: 76),
        const SizedBox(height: 16),
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: context.headingColor,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          friendlyError(body), // server errors in plain words
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: context.mutedText),
        ),
        if (action != null) ...[const SizedBox(height: 18), action!],
      ],
    ),
  );
}
