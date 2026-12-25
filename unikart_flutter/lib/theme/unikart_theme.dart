// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:unikart_client/unikart_client.dart';

/// UniKart visual palette matched to the original web theme.
class UniKartColors {
  static const navy = Color(0xFF0D1F4C);
  static const blue = Color(0xFF2563EB);
  static const blueDark = Color(0xFF1D4ED8);
  static const background = Color(0xFFF3F6FC);
  static const rolesBg = Color(0xFFE9EFF9);
  static const textDark = Color(0xFF1E293B);
  static const textMuted = Color(0xFF64748B);
  static const border = Color(0xFFDBE3F0);
  static const surfaceAlt = Color(0xFFEEF3FB);

  static const customerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0D1F4C), Color(0xFF2563EB)],
  );
  static const storeGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0F172A), Color(0xFF334155)],
  );
  static const deliveryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF065F46), Color(0xFF10B981)],
  );
  static const adminGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF7F1D1D), Color(0xFFEF4444)],
  );
  static const productThumbGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE0ECFF), Color(0xFFEFE5FF)],
  );

  static const softBlue = Color(0xFFDBEAFE);
  static const softGreen = Color(0xFFD1FAE5);
  static const softPurple = Color(0xFFEDE9FE);
  static const softOrange = Color(0xFFFFEDD5);

  static const success = Color(0xFF16A34A);
  static const danger = Color(0xFFDC2626);
  static const warning = Color(0xFFD97706);
  static const info = Color(0xFF0284C7);
}

ThemeData buildUniKartTheme() {
  final baseText = GoogleFonts.poppinsTextTheme().apply(
    bodyColor: UniKartColors.textDark,
    displayColor: UniKartColors.navy,
  );

  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: UniKartColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: UniKartColors.blue,
      primary: UniKartColors.blue,
      surface: Colors.white,
      error: UniKartColors.danger,
    ),
    textTheme: baseText,
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: UniKartColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: UniKartColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: UniKartColors.blue, width: 1.8),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: UniKartColors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: UniKartColors.blue,
        side: const BorderSide(color: UniKartColors.blue),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: GoogleFonts.poppins(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

/// Centers content and limits its width on wide desktop/web screens so cards
/// and grids never stretch awkwardly edge-to-edge.
class ResponsiveContainer extends StatelessWidget {
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = 1040,
    this.padding = EdgeInsets.zero,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Role-colored gradient app bar matching the original web navbars.
class UniKartAppBar extends StatelessWidget implements PreferredSizeWidget {
  const UniKartAppBar({
    super.key,
    required this.title,
    this.gradient = UniKartColors.customerGradient,
    this.actions,
    this.leading,
  });

  final String title;
  final Gradient gradient;
  final List<Widget>? actions;
  final Widget? leading;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        boxShadow: const [
          BoxShadow(
            color: Color(0x260F172A),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: AppBar(
        leading: leading,
        title: Text(title, overflow: TextOverflow.ellipsis),
        actions: actions,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),
    );
  }
}

/// Friendly card surface matching `.card.shadow-sm` from `style.css`.
class UniKartCard extends StatelessWidget {
  const UniKartCard({
    super.key,
    required this.child,
    this.padding,
    this.borderTopColor,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? borderTopColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120F172A),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
        border: borderTopColor == null
            ? null
            : Border(top: BorderSide(color: borderTopColor!, width: 4)),
      ),
      child: padding == null ? child : Padding(padding: padding!, child: child),
    );
  }
}

String formatRupee(double amount) {
  if (amount == amount.roundToDouble()) {
    return '₹${amount.toInt()}';
  }
  return '₹${amount.toStringAsFixed(2)}';
}

String categoryEmoji(String category) {
  final c = category.toLowerCase();
  if (c.contains('note') || c.contains('book')) return '📓';
  if (c.contains('pen')) return '✏️';
  if (c.contains('print')) return '🖨️';
  if (c.contains('file')) return '📁';
  if (c.contains('lab')) return '🧪';
  if (c.contains('snack') ||
      c.contains('food') ||
      c.contains('drink') ||
      c.contains('beverage')) {
    return '🥤';
  }
  if (c.contains('station')) return '📐';
  return '🛍️';
}

String locationTypeLabel(LocationType type) {
  return switch (type) {
    LocationType.department => 'Departments',
    LocationType.classroom => 'Classrooms',
    LocationType.hostel => 'Hostels',
    LocationType.other => 'Other places',
  };
}

({String label, Color color}) orderStatusMeta(OrderStatus status) {
  return switch (status) {
    OrderStatus.placed => (
      label: 'Order placed',
      color: UniKartColors.warning,
    ),
    OrderStatus.accepted => (
      label: 'Accepted by store',
      color: UniKartColors.info,
    ),
    OrderStatus.ready => (
      label: 'Ready for pickup',
      color: UniKartColors.blue,
    ),
    OrderStatus.outForDelivery => (
      label: 'Out for delivery',
      color: UniKartColors.blueDark,
    ),
    OrderStatus.delivered => (
      label: 'Delivered',
      color: UniKartColors.success,
    ),
    OrderStatus.rejected => (
      label: 'Rejected by store',
      color: UniKartColors.danger,
    ),
  };
}

class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Formats UTC server timestamps cleanly for local viewing.
String formatTimestamp(DateTime dt) {
  final utc = dt.toUtc();
  String two(int n) => n.toString().padLeft(2, '0');
  return '${utc.year}-${two(utc.month)}-${two(utc.day)} '
      '${two(utc.hour)}:${two(utc.minute)} (UTC)';
}

/// Extracts a friendly message from Serverpod exceptions.
String friendlyError(Object error) {
  if (error is UnikartException) return error.message;
  final text = error.toString();
  if (text.startsWith('Exception: ')) return text.substring(11);
  return text;
}
