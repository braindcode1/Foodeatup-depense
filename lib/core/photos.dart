import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';

import '../data/expenses_api.dart';
import 'config.dart';
import 'mcp_error.dart';

final invoicePickerProvider = Provider<InvoicePicker>((ref) => InvoicePicker());

/// Photos et PDF d'une facture. Les photos partent réduites à 1600 px en JPEG : la lecture est plus
/// rapide et l'envoi plus léger. Rien n'est gardé sur le téléphone.
class InvoicePicker {
  InvoicePicker({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  Future<InvoicePage?> camera() async {
    final f = await _picker.pickImage(source: ImageSource.camera, imageQuality: 92, maxWidth: 3000, maxHeight: 3000);
    return f == null ? null : InvoicePage(bytes: await reduce(await f.readAsBytes()), isPdf: false);
  }

  Future<List<InvoicePage>> gallery({int max = AppConfig.maxPages}) async {
    final files = await _picker.pickMultiImage(imageQuality: 92, limit: max);
    final pages = <InvoicePage>[];
    for (final f in files.take(max)) {
      pages.add(InvoicePage(bytes: await reduce(await f.readAsBytes()), isPdf: false));
    }
    return pages;
  }

  Future<InvoicePage?> pdf() async {
    final files = await FilePicker.pickFiles(type: FileType.custom, allowedExtensions: const ['pdf']);
    if (files.isEmpty) return null;
    final size = await files.single.length();
    if (size != null && size > AppConfig.maxPdfBytes) {
      throw McpException('Ce PDF dépasse 10 Mo : envoyez plutôt une photo de chaque page.', status: 422);
    }
    final bytes = await files.single.xFile.readAsBytes();
    if (bytes.length > AppConfig.maxPdfBytes) {
      throw McpException('Ce PDF dépasse 10 Mo : envoyez plutôt une photo de chaque page.', status: 422);
    }
    return InvoicePage(bytes: bytes, isPdf: true);
  }

  /// Ramène une photo à 1600 px de côté au plus, en JPEG (calcul hors du fil de l'écran).
  static Future<Uint8List> reduce(Uint8List bytes) => compute(reduceSync, bytes);

  static Uint8List reduceSync(Uint8List bytes) {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return bytes;
    final oriented = img.bakeOrientation(decoded);
    final side = oriented.width > oriented.height ? oriented.width : oriented.height;
    final resized = side <= AppConfig.photoMaxSide
        ? oriented
        : img.copyResize(
            oriented,
            width: oriented.width >= oriented.height ? AppConfig.photoMaxSide : null,
            height: oriented.height > oriented.width ? AppConfig.photoMaxSide : null,
            interpolation: img.Interpolation.average,
          );
    return Uint8List.fromList(img.encodeJpg(resized, quality: 82));
  }
}
