import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class CartAnimationOverlay extends StatefulWidget {
  final Widget child;
  const CartAnimationOverlay({super.key, required this.child});

  static _CartAnimationOverlayState? of(BuildContext context) =>
      context.findAncestorStateOfType<_CartAnimationOverlayState>();

  @override
  State<CartAnimationOverlay> createState() => _CartAnimationOverlayState();
}

class _CartAnimationOverlayState extends State<CartAnimationOverlay> with TickerProviderStateMixin {
  final List<Widget> _animations = [];

  void playAnimation(Offset startPos) {
    final entry = _createAnimationEntry(startPos);
    setState(() {
      _animations.add(entry);
    });

    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _animations.remove(entry);
        });
      }
    });
  }

  Widget _createAnimationEntry(Offset startPos) {
    return _FlyingIcon(
      key: UniqueKey(),
      startPos: startPos,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        ..._animations,
      ],
    );
  }
}

class _FlyingIcon extends StatefulWidget {
  final Offset startPos;
  const _FlyingIcon({super.key, required this.startPos});

  @override
  State<_FlyingIcon> createState() => _FlyingIconState();
}

class _FlyingIconState extends State<_FlyingIcon> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _positionAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));

    _positionAnimation = Tween<Offset>(
      begin: widget.startPos,
      end: const Offset(40, 40), // Target bottom corner (Cart tab)
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOutExpo));

    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.5), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 1.5, end: 0.2), weight: 70),
    ]).animate(_controller);

    _opacityAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.0), weight: 60),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 20),
    ]).animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Positioned(
          left: _positionAnimation.value.dx,
          top: _positionAnimation.value.dy,
          child: Opacity(
            opacity: _opacityAnimation.value,
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                child: const Icon(Icons.add_shopping_cart, color: Colors.white, size: 24),
              ),
            ),
          ),
        );
      },
    );
  }
}
