import 'dart:typed_data';

import 'package:flutter/widgets.dart';

// Loaded on demand: the crop screen (and its image library) is downloaded
// the first time someone crops a photo, not with the app itself, so the
// app starts faster on the web.
import 'crop_photo_view.dart' deferred as crop;

/// Opens the crop screen. Returns the cropped photo, the full photo
/// ("Use full photo"), or null if the user closed the screen.
/// [idCard] starts with the CNIC (ID card) shape. [start] is the part that is
/// selected at first, from 0 to 1 over the photo.
Future<Uint8List?> openCropper(
  BuildContext context,
  Uint8List bytes, {
  String title = 'Crop photo',
  bool idCard = false,
  Rect? start,
}) async {
  await crop.loadLibrary();
  if (!context.mounted) return null;
  return crop.cropPhoto(
    context,
    bytes,
    title: title,
    shapes: idCard ? crop.CropShape.cnic : crop.CropShape.photo,
    start: start,
  );
}
