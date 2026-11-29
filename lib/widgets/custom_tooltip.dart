import 'dart:async';

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CustomTooltip extends StatefulWidget {
  final Widget child;
  final String message;
  final Duration duration;
  final Duration showDelay;
  final Duration hideDelay;
  final double verticalOffset;
  final bool preferBelow;
  final EdgeInsetsGeometry padding;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final TextStyle? textStyle;

  const CustomTooltip({
    Key? key,
    required this.child,
    required this.message,
    this.duration = const Duration(milliseconds: 500),
    this.showDelay = const Duration(milliseconds: 200),
    this.hideDelay = const Duration(milliseconds: 100),
    this.verticalOffset = 16, // tooltip_y_offset_touch from dimen
    this.preferBelow = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 6.5),
    this.borderRadius,
    this.backgroundColor,
    this.textStyle,
  }) : super(key: key);

  @override
  State<CustomTooltip> createState() => _CustomTooltipState();
}

class _CustomTooltipState extends State<CustomTooltip>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<Offset> _slideAnimation;
  OverlayEntry? _overlayEntry;
  Timer? _showTimer;
  Timer? _hideTimer;
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _opacityAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _showTimer?.cancel();
    _hideTimer?.cancel();
    _removeOverlay();
    _controller.dispose();
    super.dispose();
  }

  void _showTooltip() {
    _hideTimer?.cancel();
    _showTimer?.cancel();

    _showTimer = Timer(widget.showDelay, () {
      if (!_isVisible && mounted && context.mounted) {
        _createOverlay();
        _controller.forward();
        _isVisible = true;
      }
    });
  }

  void _hideTooltip() {
    _showTimer?.cancel();
    _hideTimer?.cancel();

    _hideTimer = Timer(widget.hideDelay, () {
      if (_isVisible && mounted && context.mounted) {
        _controller.reverse().then((_) {
          if (mounted && context.mounted) {
            _removeOverlay();
            _isVisible = false;
          }
        });
      }
    });
  }

  void _createOverlay() {
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final offset = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;

    double top, left;

    if (widget.preferBelow) {
      top = offset.dy + size.height + widget.verticalOffset;
    } else {
      top = offset.dy - widget.verticalOffset;
    }

    left = offset.dx + (size.width / 2);

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: top,
        left: left,
        child: Transform.translate(
          offset: const Offset(0, 0), // Will be centered by the slide animation
          child: FadeTransition(
            opacity: _opacityAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: _buildTooltip(),
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  Widget _buildTooltip() {
    final theme = Theme.of(context);

    return Container(
      padding: widget.padding,
      decoration: BoxDecoration(
        color: widget.backgroundColor ??
            (theme.tooltipTheme.decoration is BoxDecoration
                ? (theme.tooltipTheme.decoration as BoxDecoration).color
                : null) ??
            (AppTheme.lightTheme.tooltipTheme.decoration is BoxDecoration
                ? (AppTheme.lightTheme.tooltipTheme.decoration as BoxDecoration).color
                : null) ??
            const Color(0xFF323232),
        borderRadius: widget.borderRadius ?? BorderRadius.circular(4),
      ),
      child: Text(
        widget.message,
        style: widget.textStyle ?? theme.tooltipTheme.textStyle ?? const TextStyle(
          fontSize: 12,
          color: Colors.white,
          height: 1.3,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _showTooltip(),
      onExit: (_) => _hideTooltip(),
      child: GestureDetector(
        onLongPress: _showTooltip,
        onLongPressUp: _hideTooltip,
        onLongPressEnd: (_) => _hideTooltip(),
        child: widget.child,
      ),
    );
  }
}

class TooltipDemo extends StatelessWidget {
  const TooltipDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        CustomTooltip(
          message: 'This is a tooltip',
          child: ElevatedButton(
            onPressed: () {},
            child: const Text('Hover me'),
          ),
        ),
        CustomTooltip(
          message: 'Long press for tooltip',
          child: ElevatedButton(
            onPressed: () {},
            child: const Text('Long press me'),
          ),
        ),
        CustomTooltip(
          message: 'Custom styled tooltip',
          backgroundColor: Colors.blue[900],
          textStyle: const TextStyle(color: Colors.white, fontSize: 14),
          child: ElevatedButton(
            onPressed: () {},
            child: const Text('Custom style'),
          ),
        ),
      ],
    );
  }
}