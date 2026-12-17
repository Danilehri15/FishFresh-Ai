import 'dart:typed_data';

import 'package:crop_your_image/crop_your_image.dart';
import 'package:flutter/material.dart';

import 'top_toast.dart';

class CropShape {
  final String label;
  final double? ratio; // width / height; null = free
  final IconData icon;
  const CropShape(this.label, this.ratio, this.icon);

  static const free = CropShape('Free', null, Icons.crop_free_rounded);
  static const square = CropShape('Square', 1, Icons.crop_square_rounded);
  static const landscape = CropShape(
    '4:3',
    4 / 3,
    Icons.crop_landscape_rounded,
  );
  static const wide = CropShape('16:9', 16 / 9, Icons.crop_16_9_rounded);
  static const idCard = CropShape(
    'ID card',
    85.6 / 54,
    Icons.badge_outlined,
  ); // CNIC size

  static const photo = [free, square, landscape, wide];
  static const cnic = [idCard, free];
}

/// Opens the crop screen for a photo the user just took or picked.
/// Returns the cropped photo, the full photo ("Use full photo"), or null
/// if the user closed the screen.
Future<Uint8List?> cropPhoto(
  BuildContext context,
  Uint8List bytes, {
  String title = 'Crop photo',
  List<CropShape> shapes = CropShape.photo,
  bool lens = false,
}) {
  return Navigator.of(context).push<Uint8List>(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) =>
          CropPhotoView(bytes: bytes, title: title, shapes: shapes, lens: lens),
    ),
  );
}

class CropPhotoView extends StatefulWidget {
  final Uint8List bytes;
  final String title;
  final List<CropShape> shapes;

  /// Google Lens-style: no aspect-ratio chips and no "Use full photo" button —
  /// just a free-form draggable frame, pre-placed on the main subject.
  final bool lens;

  const CropPhotoView({
    super.key,
    required this.bytes,
    required this.title,
    required this.shapes,
    this.lens = false,
  });

  @override
  State<CropPhotoView> createState() => _CropPhotoViewState();
}

class _CropPhotoViewState extends State<CropPhotoView> {
  final _controller = CropController();
  late CropShape _shape = widget.shapes.first;
  CropStatus _status = CropStatus.loading;

  bool get _busy => _status != CropStatus.ready;

  void _onCropped(CropResult result) {
    switch (result) {
      case CropSuccess(:final croppedImage):
        Navigator.pop(context, croppedImage);
      case CropFailure(:final cause):
        setState(() => _status = CropStatus.ready);
        showTopToast(
          context,
          'Could not crop this photo: $cause',
          kind: ToastKind.error,
        );
    }
  }

  void _setShape(CropShape s) {
    setState(() => _shape = s);
    _controller.aspectRatio = s.ratio;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(widget.title),
        leading: IconButton(
          tooltip: 'Cancel',
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Crop(
                  image: widget.bytes,
                  controller: _controller,
                  aspectRatio: widget.lens ? null : _shape.ratio,
                  radius: widget.lens ? 16 : 0,
                  cornerDotBuilder: widget.lens
                      ? (size, edge) => const DotControl(color: Colors.white)
                      : null,
                  initialRectBuilder: InitialRectBuilder.withBuilder(
                    (viewport, image) {
                      // Lens mode: frame the main subject (centred ~82%);
                      // otherwise start with the whole photo / ratio fit.
                      if (widget.lens) {
                        return Rect.fromCenter(
                          center: image.center,
                          width: image.width * 0.82,
                          height: image.height * 0.82,
                        );
                      }
                      return _shape.ratio == null
                          ? image
                          : _fit(image, _shape.ratio!);
                    },
                  ),
                  baseColor: Colors.black,
                  maskColor: Colors.black.withValues(alpha: 0.6),
                  onStatusChanged: (s) => setState(() => _status = s),
                  progressIndicator: const CircularProgressIndicator(
                    color: Colors.white,
                  ),
                  onCropped: _onCropped,
                ),
              ),
            ),
            Text(
              widget.lens
                  ? 'Drag the frame to fit the fish'
                  : 'Drag the corners to choose the part to keep',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 10),
            if (!widget.lens && widget.shapes.length > 1)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    for (final s in widget.shapes)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: ChoiceChip(
                          avatar: Icon(
                            s.icon,
                            size: 18,
                            color: s == _shape ? Colors.black : Colors.white,
                          ),
                          label: Text(s.label),
                          selected: s == _shape,
                          showCheckmark: false,
                          onSelected: _busy ? null : (_) => _setShape(s),
                          labelStyle: TextStyle(
                            color: s == _shape ? Colors.black : Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                          // M3 chips take their fill from `color`
                          color: WidgetStateProperty.resolveWith(
                            (st) => st.contains(WidgetState.selected)
                                ? Colors.white
                                : const Color(0xFF2A2A2A),
                          ),
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: 0.3),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Row(
                children: [
                  // "Use full photo" is only for the non-Lens flows.
                  if (!widget.lens) ...[
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: 0.5),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: _status == CropStatus.cropping
                            ? null
                            : () => Navigator.pop(context, widget.bytes),
                        child: const Text('Use full photo'),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: _busy
                          ? null
                          : () {
                              setState(() => _status = CropStatus.cropping);
                              _controller.crop();
                            },
                      icon: _status == CropStatus.cropping
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.black,
                              ),
                            )
                          : Icon(widget.lens
                              ? Icons.auto_awesome
                              : Icons.crop_rounded),
                      label: Text(
                        _status == CropStatus.cropping
                            ? (widget.lens ? 'Scanning…' : 'Cropping…')
                            : (widget.lens ? 'Scan' : 'Crop'),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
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

  /// Largest rect of [ratio] centred inside [r].
  static Rect _fit(Rect r, double ratio) {
    var w = r.width;
    var h = w / ratio;
    if (h > r.height) {
      h = r.height;
      w = h * ratio;
    }
    return Rect.fromCenter(center: r.center, width: w, height: h);
  }
}
