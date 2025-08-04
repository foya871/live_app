import 'package:flutter/material.dart';

enum SlideToggleWidgetPositon { left, right }

class SlideToggleWidgetController {
  _State? _state;

  bool get isExpanded => _state?.isExpanded ?? false;
  void toggle() => _state?.toggle();
  void expand() => _state?.expand();
  void collapse() => _state?.collapse();
}

class SlideToggleWidget extends StatefulWidget {
  final Widget child;
  final SlideToggleWidgetPositon positon;
  final double childWidth;
  final double childVisibleWidth;
  final SlideToggleWidgetController controller;
  final Curve curve;
  final Duration duration;
  const SlideToggleWidget({
    super.key,
    required this.child,
    required this.positon,
    required this.childWidth,
    required this.childVisibleWidth,
    required this.controller,
    this.curve = Curves.easeInOut,
    this.duration = const Duration(milliseconds: 300),
  });

  @override
  State<SlideToggleWidget> createState() => _State();
}

class _State extends State<SlideToggleWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  bool isExpanded = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    final begin = switch (widget.positon) {
      SlideToggleWidgetPositon.right =>
        widget.childWidth - widget.childVisibleWidth,
      SlideToggleWidgetPositon.left =>
        -(widget.childWidth - widget.childVisibleWidth)
    };

    _animation = Tween<double>(begin: begin, end: 0).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    ));

    widget.controller._state = this;
  }

  @override
  void dispose() {
    widget.controller._state = null;
    _controller.dispose();
    super.dispose();
  }

  void toggle() {
    if (isExpanded) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    isExpanded = !isExpanded;
  }

  void expand() {
    if (!isExpanded) {
      toggle();
    }
  }

  void collapse() {
    if (isExpanded) {
      toggle();
    }
  }

  Alignment get alignment => switch (widget.positon) {
        SlideToggleWidgetPositon.left => Alignment.centerLeft,
        SlideToggleWidgetPositon.right => Alignment.centerRight,
      };

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: SizedBox(
        width: widget.childWidth,
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            final offset = Offset(_animation.value, 0);
            return Transform.translate(offset: offset, child: child);
          },
          child: widget.child,
        ),
      ),
    );
  }
}
