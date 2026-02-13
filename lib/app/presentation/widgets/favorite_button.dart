import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback? onPressed;
  final double size;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? backgroundColor;
  final bool showBackground;
  final bool showBorder;
  final EdgeInsetsGeometry? padding;

  const FavoriteButton({
    super.key,
    required this.isFavorite,
    this.onPressed,
    this.size = 36,
    this.activeColor = Colors.red,
    this.inactiveColor = Colors.grey,
    this.backgroundColor,
    this.showBackground = true,
    this.showBorder = false,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: size,
        height: size,
        padding: padding ?? EdgeInsets.all(size * 0.2),
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          shape: BoxShape.circle,
          border: showBorder
              ? Border.all(
                  color: isFavorite ? activeColor! : inactiveColor!,
                  width: 1.5,
                )
              : null,
          boxShadow: showBackground
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Icon(
            isFavorite ? Iconsax.heart5 : Iconsax.heart,
            color: isFavorite ? activeColor : inactiveColor,
            size: size * 0.5,
          ),
        ),
      ),
    );
  }

  Color? _getBackgroundColor() {
    if (!showBackground) return Colors.transparent;
    if (backgroundColor != null) return backgroundColor;
    return isFavorite ? activeColor!.withValues(alpha: 0.1) : Colors.white;
  }
}

// Alternative: Favorite Button with Scale Animation
class AnimatedFavoriteButton extends StatefulWidget {
  final bool isFavorite;
  final VoidCallback? onPressed;
  final double size;
  final Color? activeColor;
  final Color? inactiveColor;

  const AnimatedFavoriteButton({
    Key? key,
    required this.isFavorite,
    this.onPressed,
    this.size = 36,
    this.activeColor = Colors.red,
    this.inactiveColor = Colors.grey,
  }) : super(key: key);

  @override
  _AnimatedFavoriteButtonState createState() => _AnimatedFavoriteButtonState();
}

class _AnimatedFavoriteButtonState extends State<AnimatedFavoriteButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
  }

  @override
  void didUpdateWidget(AnimatedFavoriteButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isFavorite != oldWidget.isFavorite && widget.isFavorite) {
      _controller.forward().then((_) => _controller.reverse());
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.onPressed != null) {
          widget.onPressed!();
        }
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: widget.isFavorite
                ? widget.activeColor!.withValues(alpha: 0.1)
                : Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Icon(
              widget.isFavorite ? Iconsax.heart5 : Iconsax.heart,
              color: widget.isFavorite
                  ? widget.activeColor
                  : widget.inactiveColor,
              size: widget.size * 0.5,
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

// Alternative: Favorite Button with Hero Animation
class HeroFavoriteButton extends StatelessWidget {
  final String heroTag;
  final bool isFavorite;
  final VoidCallback? onPressed;
  final double size;

  const HeroFavoriteButton({
    Key? key,
    required this.heroTag,
    required this.isFavorite,
    this.onPressed,
    this.size = 36,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: heroTag,
      child: FavoriteButton(
        isFavorite: isFavorite,
        onPressed: onPressed,
        size: size,
      ),
    );
  }
}
