import 'package:intl/intl.dart';

/// Formats français : 1 248,62 €, 03/11/2026, novembre 2026.
class Fmt {
  Fmt._();

  static final _euro = NumberFormat.currency(locale: 'fr_FR', symbol: '€', decimalDigits: 2);
  static final _euroRond = NumberFormat.currency(locale: 'fr_FR', symbol: '€', decimalDigits: 0);
  static final _nombre = NumberFormat.decimalPattern('fr_FR');

  static String euro(num? v) => v == null ? '—' : _euro.format(v).replaceAll(' ', ' ').replaceAll(' ', ' ');

  static String euroRond(num? v) => v == null ? '—' : _euroRond.format(v).replaceAll(' ', ' ').replaceAll(' ', ' ');

  static String nombre(num v) => _nombre.format(v).replaceAll(' ', ' ').replaceAll(' ', ' ');

  /// « 2026-11-03 » → « 03/11/2026 ». Texte vide si la date est absente ou illisible.
  static String date(String? iso) {
    final d = parseDate(iso);
    return d == null ? '' : DateFormat('dd/MM/yyyy').format(d);
  }

  static DateTime? parseDate(String? iso) {
    if (iso == null || iso.isEmpty) return null;
    return DateTime.tryParse(iso.length >= 10 ? iso.substring(0, 10) : iso);
  }

  /// « 2026-11 » → « novembre 2026 ».
  static String mois(String ym) {
    final d = DateTime.tryParse('$ym-01');
    return d == null ? ym : DateFormat('MMMM yyyy', 'fr_FR').format(d);
  }

  static String moisCourant([DateTime? now]) => DateFormat('yyyy-MM').format(now ?? DateTime.now());

  static String moisPrecedent(String ym) {
    final d = DateTime.parse('$ym-01');
    return DateFormat('yyyy-MM').format(DateTime(d.year, d.month - 1));
  }

  static String moisSuivant(String ym) {
    final d = DateTime.parse('$ym-01');
    return DateFormat('yyyy-MM').format(DateTime(d.year, d.month + 1));
  }

  static String iso(DateTime d) => DateFormat('yyyy-MM-dd').format(d);

  static String taux(num v) => '${_nombre.format(v)} %'.replaceAll(' ', ' ');
}

/// Le serveur rend parfois les montants en texte (« 48.66 ») : lecture tolérante.
double? toDouble(Object? v) {
  if (v == null) return null;
  if (v is num) return v.toDouble();
  return double.tryParse(v.toString().replaceAll(',', '.'));
}

double toDouble0(Object? v) => toDouble(v) ?? 0;

int? toInt(Object? v) {
  if (v == null) return null;
  if (v is int) return v;
  if (v is num) return v.toInt();
  return int.tryParse(v.toString());
}

String? toStr(Object? v) {
  if (v == null) return null;
  final s = v.toString();
  return s.isEmpty ? null : s;
}

bool toBool(Object? v) => v == true || v == 1 || v == '1' || v == 'true';

List<Map<String, dynamic>> toMapList(Object? v) => v is List ? v.whereType<Map>().map((m) => Map<String, dynamic>.from(m)).toList() : const [];

Map<String, dynamic> toMap(Object? v) => v is Map ? Map<String, dynamic>.from(v) : const {};
