import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/session.dart';
import '../../app/theme.dart';
import '../../core/config.dart';
import '../../core/photos.dart';
import '../../data/expenses_api.dart';
import '../../widgets/common.dart';

/// 03 — Scanner : une photo par page (6 au plus) ou un PDF, puis `scan_expense_invoice`.
/// Rien n'est enregistré à cette étape.
class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key});

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen> {
  final _pages = <InvoicePage>[];
  bool _reading = false;

  bool get _hasPdf => _pages.any((p) => p.isPdf);
  bool get _full => _hasPdf || _pages.length >= AppConfig.maxPages;

  Future<void> _add(Future<List<InvoicePage>> Function(InvoicePicker p) pick) async {
    try {
      final added = await pick(ref.read(invoicePickerProvider));
      if (!mounted || added.isEmpty) return;
      setState(() {
        if (added.any((p) => p.isPdf)) {
          _pages
            ..clear()
            ..add(added.first);
        } else {
          _pages.addAll(added.take(AppConfig.maxPages - _pages.length));
        }
      });
    } catch (e) {
      if (mounted) toast(context, messageOf(e), error: true);
    }
  }

  Future<void> _read() async {
    setState(() => _reading = true);
    try {
      final preview = await ref.read(apiProvider).scanInvoice(List.of(_pages));
      if (!mounted) return;
      context.pushReplacement('/review', extra: preview);
    } catch (e) {
      await ref.read(sessionProvider.notifier).onError(e);
      if (mounted) toast(context, messageOf(e), error: true);
    } finally {
      if (mounted) setState(() => _reading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.scanner,
      appBar: AppBar(backgroundColor: C.scanner, foregroundColor: Colors.white, title: const Text('Scanner une facture')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _pages.isEmpty
                    ? _Frame(onCamera: () => _add((p) async => [?await p.camera()]))
                    : GridView.count(
                        crossAxisCount: 3,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: .72,
                        children: [for (final (i, p) in _pages.indexed) _Thumb(page: p, index: i, onRemove: () => setState(() => _pages.removeAt(i)))],
                      ),
              ),
              const SizedBox(height: 12),
              Text(
                _hasPdf
                    ? 'PDF prêt à être lu.'
                    : '${_pages.length} / ${AppConfig.maxPages} page${_pages.length > 1 ? 's' : ''} · une photo par page, bien à plat, sans reflet.',
                style: const TextStyle(color: Colors.white70, fontSize: 12),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _Action(icon: Icons.photo_camera_outlined, label: 'Photo', onTap: _full ? null : () => _add((p) async => [?await p.camera()])),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _Action(
                      icon: Icons.photo_library_outlined,
                      label: 'Galerie',
                      onTap: _full ? null : () => _add((p) => p.gallery(max: AppConfig.maxPages - _pages.length)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _Action(icon: Icons.picture_as_pdf_outlined, label: 'PDF', onTap: () => _add((p) async => [?await p.pdf()])),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: C.accent, foregroundColor: C.ink),
                onPressed: _pages.isEmpty || _reading ? null : _read,
                icon: _reading
                    ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: C.ink))
                    : const Icon(Icons.auto_awesome_rounded),
                label: Text(_reading ? 'Lecture en cours…' : 'Lire la facture'),
              ),
              if (_reading)
                const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: Text(
                    'FoodEatUp lit la facture, cela prend quelques secondes.',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Frame extends StatelessWidget {
  const _Frame({required this.onCamera});

  final VoidCallback onCamera;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onCamera,
    borderRadius: BorderRadius.circular(20),
    child: Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white24, width: 2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.document_scanner_outlined, color: Colors.white, size: 56),
            SizedBox(height: 12),
            Text(
              'Photographiez la facture',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16),
            ),
            SizedBox(height: 4),
            Text('Toute la page dans le cadre', style: TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      ),
    ),
  );
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.page, required this.index, required this.onRemove});

  final InvoicePage page;
  final int index;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: page.isPdf
            ? Container(
                color: Colors.white,
                child: const Icon(Icons.picture_as_pdf_rounded, color: C.danger, size: 40),
              )
            : Image.memory(Uint8List.fromList(page.bytes), fit: BoxFit.cover, semanticLabel: 'Page ${index + 1}'),
      ),
      Positioned(
        left: 6,
        bottom: 6,
        child: Pill('Page ${index + 1}', color: Colors.white, background: Colors.black54),
      ),
      Positioned(
        right: 0,
        top: 0,
        child: IconButton(
          tooltip: 'Retirer la page ${index + 1}',
          onPressed: onRemove,
          icon: const CircleAvatar(
            radius: 14,
            backgroundColor: Colors.black54,
            child: Icon(Icons.close_rounded, size: 16, color: Colors.white),
          ),
        ),
      ),
    ],
  );
}

class _Action extends StatelessWidget {
  const _Action({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => OutlinedButton(
    style: OutlinedButton.styleFrom(
      foregroundColor: Colors.white,
      side: const BorderSide(color: Colors.white24),
      minimumSize: const Size(0, 64),
    ),
    onPressed: onTap,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    ),
  );
}
