import 'package:flutter/material.dart';

class OldMoneyMaroonTheme {
  static const Color burgundy = Color(0xFF4A1220);
  static const Color burgundyDeep = Color(0xFF2B0812);
  static const Color antiqueGold = Color(0xFFCFA866);
  static const Color linenIvory = Color(0xFFF9F4EE);
  static const Color parchmentCard = Color(0xFFF1E8DF);
  static const Color inkEspresso = Color(0xFF241619);

  static ThemeData themeData() {
    final scheme = ColorScheme.fromSeed(
      seedColor: burgundy,
      primary: burgundy,
      secondary: antiqueGold,
      surface: linenIvory,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: linenIvory,
      // Visual Change 1: Old-money color palette & top bar styling
      appBarTheme: const AppBarTheme(
        backgroundColor: burgundyDeep,
        foregroundColor: linenIvory,
        elevation: 0,
        centerTitle: true,
      ),
      // Visual Change 2: Framed heritage cards with hairline gold border
      cardTheme: CardThemeData(
        color: parchmentCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: antiqueGold.withValues(alpha: 0.65),
            width: 1.1,
          ),
        ),
      ),
      // Visual Change 3: Crisp editorial inputs & clear error borders
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: burgundy.withValues(alpha: 0.25)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: burgundy, width: 1.7),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF9E1B32), width: 1.4),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF9E1B32), width: 1.8),
        ),
      ),
    );
  }
}

/// Editorial heritage header banner (supports Visual Change 2).
class HeritageSuiteHeader extends StatelessWidget {
  const HeritageSuiteHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: OldMoneyMaroonTheme.burgundyDeep,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: OldMoneyMaroonTheme.antiqueGold.withValues(alpha: 0.7),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'GRAND ESTATE RESERVATIONS',
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 2.2,
              color: OldMoneyMaroonTheme.antiqueGold,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: const TextStyle(
              fontSize: 21,
              fontFamily: 'Georgia',
              color: OldMoneyMaroonTheme.linenIvory,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 13,
              color: OldMoneyMaroonTheme.linenIvory.withValues(alpha: 0.82),
            ),
          ),
        ],
      ),
    );
  }
}

/// Animation 1: AnimatedContainer for room/suite selection state.
class SuiteSelectionTile extends StatelessWidget {
  const SuiteSelectionTile({
    super.key,
    required this.selected,
    required this.onTap,
    required this.child,
  });

  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
      margin: EdgeInsets.symmetric(vertical: selected ? 6 : 4),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: selected
            ? OldMoneyMaroonTheme.burgundy
            : OldMoneyMaroonTheme.parchmentCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: selected
              ? OldMoneyMaroonTheme.antiqueGold
              : OldMoneyMaroonTheme.burgundy.withValues(alpha: 0.22),
          width: selected ? 1.8 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: OldMoneyMaroonTheme.burgundyDeep.withValues(
              alpha: selected ? 0.16 : 0.05,
            ),
            blurRadius: selected ? 12 : 4,
            offset: Offset(0, selected ? 5 : 2),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: child,
      ),
    );
  }
}

/// Animation 2: AnimatedSwitcher for booking status / confirmation banners.
class ReservationStatusSwitcher extends StatelessWidget {
  const ReservationStatusSwitcher({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 280),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.06),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
