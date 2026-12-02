import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import '../theme/semantic_colors.dart';

/// The glowing feature icons from the deck's cover (slide 1), extracted by
/// `tool/extract_deck_art.py`.
enum DeckArt {
  calendar,
  stethoscope,
  baby,
  nutrition,
  growth,
  vaccine,
  heart;

  String get asset => 'assets/images/icon_$name.png';
}

/// Larger illustrations from the deck.
abstract final class DeckImages {
  /// Mother-and-child cover photo with the glowing icons (slide 1).
  static const heroFamily = 'assets/images/hero_family.jpg';

  /// Baby-in-womb illustration from the "Week 24" mock-up card (slide 19).
  static const babyWomb = 'assets/images/baby_womb.png';

  /// Mother-and-baby emblem from the welcome mock-up (slide 2).
  static const logo = 'assets/images/logo_mother_baby.png';

  static const all = [
    heroFamily,
    babyWomb,
    logo,
    'assets/images/icon_calendar.png',
    'assets/images/icon_stethoscope.png',
    'assets/images/icon_baby.png',
    'assets/images/icon_nutrition.png',
    'assets/images/icon_growth.png',
    'assets/images/icon_vaccine.png',
    'assets/images/icon_heart.png',
  ];
}

/// One of the deck's glossy icon tiles. Decorative: the label beside it
/// carries the meaning.
class ArtIcon extends StatelessWidget {
  const ArtIcon(this.art, {super.key, this.size = 52});

  final DeckArt art;
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Image.asset(
      art.asset,
      width: size,
      height: size,
      filterQuality: FilterQuality.medium,
      cacheWidth: (size * 3).round(),
    ),
  );
}

/// A Material icon on a soft circular tile (mock-up "Next ANC" style).
class IconBubble extends StatelessWidget {
  const IconBubble({
    super.key,
    required this.icon,
    required this.tile,
    this.size = 48,
  });

  final IconData icon;
  final TileColors tile;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: tile.background, shape: BoxShape.circle),
    alignment: Alignment.center,
    child: Icon(icon, color: tile.accent, size: size * 0.52),
  );
}

/// Rounded image used for illustrations; never announced.
class DeckIllustration extends StatelessWidget {
  const DeckIllustration(
    this.asset, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.radius = 0,
  });

  final String asset;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      asset,
      width: width,
      height: height,
      fit: fit,
      filterQuality: FilterQuality.medium,
    );
    return ExcludeSemantics(
      child: radius == 0
          ? image
          : ClipRRect(
              borderRadius: BorderRadius.circular(radius),
              child: image,
            ),
    );
  }
}

/// The two-tone "Pregnancy 9+3 Care" word-mark from the welcome mock-up.
class Wordmark extends StatelessWidget {
  const Wordmark({super.key, required this.first, required this.second});

  final String first;
  final String second;

  @override
  Widget build(BuildContext context) {
    final semantic = SemanticColors.of(context);
    final style = Theme.of(context).textTheme.headlineMedium;
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$first ',
            style: style?.copyWith(color: semantic.plum),
          ),
          TextSpan(
            text: second,
            style: style?.copyWith(color: semantic.brand),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}

/// Spacing helper used between stacked cards.
const cardGap = SizedBox(height: AppSpacing.lg);
