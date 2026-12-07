// MoonLink visual-only theme for RustDesk 1.5.4.
// Original MoonLink artwork and theme. RustDesk keeps its upstream AGPL-3.0 license.
import 'package:flutter/material.dart';

ThemeData lunarTheme(ThemeData base) {
  final night = base.brightness == Brightness.dark;
  final bg = night ? const Color(0xff211833) : const Color(0xfffff1fb);
  final panel = night ? const Color(0xff39264e) : const Color(0xffefddf7);
  final ink = night ? const Color(0xffffe9fa) : const Color(0xff43275e);
  final rose = night ? const Color(0xfff0a3ce) : const Color(0xff91316f);
  final gold = night ? const Color(0xffe6bc7e) : const Color(0xff987038);
  final onRose = night ? const Color(0xff32152d) : Colors.white;
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.zero,
    side: BorderSide(color: gold, width: 1.5));
  final scheme = base.colorScheme.copyWith(primary: rose, onPrimary: onRose,
    secondary: gold, onSecondary: night ? const Color(0xff261832) : Colors.white,
    surface: panel, onSurface: ink, background: bg, onBackground: ink);
  final button = ElevatedButton.styleFrom(backgroundColor: rose,
    foregroundColor: onRose, shape: shape);
  return base.copyWith(colorScheme: scheme, scaffoldBackgroundColor: bg,
    canvasColor: bg, cardColor: panel, dialogBackgroundColor: panel,
    dividerColor: gold.withOpacity(.55), primaryColor: rose,
    hoverColor: night ? const Color(0xff51365e) : const Color(0xffe8c5e8),
    textTheme: base.textTheme.apply(bodyColor: ink, displayColor: ink),
    appBarTheme: base.appBarTheme.copyWith(backgroundColor: panel,
      foregroundColor: ink, elevation: 0),
    popupMenuTheme: base.popupMenuTheme.copyWith(color: panel, shape: shape),
    elevatedButtonTheme: ElevatedButtonThemeData(style:
      (base.elevatedButtonTheme.style ?? const ButtonStyle()).merge(button)),
    outlinedButtonTheme: OutlinedButtonThemeData(style:
      (base.outlinedButtonTheme.style ?? const ButtonStyle()).merge(
        OutlinedButton.styleFrom(foregroundColor: ink, backgroundColor: panel,
          shape: shape, side: BorderSide(color: gold)))),
    textButtonTheme: TextButtonThemeData(style:
      (base.textButtonTheme.style ?? const ButtonStyle()).merge(
        TextButton.styleFrom(foregroundColor: rose, shape: shape))),
    inputDecorationTheme: base.inputDecorationTheme.copyWith(
      fillColor: panel,
      border: OutlineInputBorder(borderRadius: BorderRadius.zero),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.zero,
        borderSide: BorderSide(color: rose, width: 2))),
  );
}

// Decorative border does not consume any input or conceal permission controls.
// The remote framebuffer retains its original layout.
class LunarEdge extends StatelessWidget {
  final Widget child;
  const LunarEdge({super.key, required this.child});
  @override
  Widget build(BuildContext context) => Stack(fit: StackFit.passthrough,
    children: [child, const Positioned.fill(child: IgnorePointer(
      child: ExcludeSemantics(child: CustomPaint(painter: _LunarEdgePainter()))))]);
}

class _LunarEdgePainter extends CustomPainter {
  const _LunarEdgePainter();
  @override
  void paint(Canvas canvas, Size size) {
    if (size.width < 100 || size.height < 100) return;
    final p = Paint()..color = const Color(0xffe6bc7e)..isAntiAlias = false;
    canvas.drawRect(Rect.fromLTWH(0, size.height - 2, size.width, 2), p);
    for (final x in [8.0, size.width - 18]) {
      canvas.drawRect(Rect.fromLTWH(x + 4, size.height - 10, 2, 8), p);
      canvas.drawRect(Rect.fromLTWH(x, size.height - 7, 10, 2), p);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
