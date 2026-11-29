import 'package:flutter/material.dart';
import '../painters/checkbox_painter.dart';

class AnimatedRadio extends StatefulWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;
  final double size;

  const AnimatedRadio({
    Key? key,
    required this.value,
    this.onChanged,
    this.activeColor,
    this.size = 24,
  }) : super(key: key);

  @override
  State<AnimatedRadio> createState() => _AnimatedRadioState();
}

class _AnimatedRadioState extends State<AnimatedRadio>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _ringAnimation;
  late Animation<double> _dotAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 333), // 0x14d = 333ms from Ol.xml/K5.xml
      vsync: this,
    );

    // Ring animation - faster
    _ringAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    // Dot animation - slightly delayed
    _dotAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 1.0, curve: Curves.elasticOut),
      ),
    );

    if (widget.value) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(AnimatedRadio oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      widget.value ? _controller.forward() : _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeColor = widget.activeColor ?? theme.colorScheme.primary;
    final inactiveColor = theme.colorScheme.onSurface.withOpacity(0.38);

    return GestureDetector(
      onTap: widget.onChanged == null
          ? null
          : () {
              final newValue = !widget.value;
              widget.onChanged?.call(newValue);
              newValue ? _controller.forward() : _controller.reverse();
            },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            size: Size(widget.size, widget.size),
            painter: RadioPainter(
              progress: _controller.value,
              ringProgress: _ringAnimation.value,
              dotProgress: _dotAnimation.value,
              activeColor: activeColor,
              inactiveColor: inactiveColor,
            ),
          );
        },
      ),
    );
  }
}

class AnimatedRadioWithLabel extends StatelessWidget {
  final bool value;
  final String label;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;

  const AnimatedRadioWithLabel({
    Key? key,
    required this.value,
    required this.label,
    this.onChanged,
    this.activeColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedRadio(
          value: value,
          onChanged: onChanged,
          activeColor: activeColor,
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ],
    );
  }
}

class RadioGroup<T> extends StatelessWidget {
  final T value;
  final List<RadioOption<T>> options;
  final ValueChanged<T?> onChanged;
  final Color? activeColor;

  const RadioGroup({
    Key? key,
    required this.value,
    required this.options,
    required this.onChanged,
    this.activeColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: options.map((option) {
        return RadioListTile<T>(
          value: option.value,
          groupValue: value,
          title: Text(option.label),
          subtitle: option.subtitle != null ? Text(option.subtitle!) : null,
          onChanged: onChanged,
          activeColor: activeColor,
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.trailing,
        );
      }).toList(),
    );
  }
}

class RadioOption<T> {
  final T value;
  final String label;
  final String? subtitle;

  const RadioOption({
    required this.value,
    required this.label,
    this.subtitle,
  });
}