import 'package:flutter/material.dart';

import 'safe_state.dart';

class EasyAnimateExpandableButtonController {
  _State? _state;
  void expand() => _state?.expand();
  void collapse() => _state?.collapse();
  void toggle() => _state?.toggle();
  bool? get isExpanded => _state?._isExpanded;
}

class EasyAnimateExpandableButton extends StatefulWidget {
  final VoidCallback? onTapCollapse;
  final VoidCallback? onTapExpand;
  final Widget expandWidget;
  final Widget collapseWidget;
  final bool initExpanded;
  final Duration duration;
  final EasyAnimateExpandableButtonController? controller;

  const EasyAnimateExpandableButton({
    super.key,
    required this.collapseWidget,
    required this.expandWidget,
    this.onTapExpand,
    this.onTapCollapse,
    this.initExpanded = true,
    this.duration = const Duration(milliseconds: 300),
    this.controller,
  });

  @override
  State<EasyAnimateExpandableButton> createState() => _State();
}

class _State extends SafeState<EasyAnimateExpandableButton> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    widget.controller?._state = this;
    _isExpanded = widget.initExpanded;
  }

  @override
  void dispose() {
    if (widget.controller?._state == this) {
      widget.controller?._state = null;
    }
    super.dispose();
  }

  void expand() {
    if (isExpanded) return;
    setState(() => _isExpanded = true);
  }

  void collapse() {
    if (!_isExpanded) return;
    setState(() => _isExpanded = false);
  }

  void toggle() => _isExpanded ? collapse() : expand();
  bool get isExpanded => _isExpanded;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
        duration: widget.duration,
        transitionBuilder: (Widget child, Animation<double> animation) =>
            FadeTransition(
          opacity: animation,
          child: SizeTransition(
            sizeFactor: animation,
            axis: Axis.horizontal,
            child: child,
          ),
        ),
        child: _isExpanded
            ? GestureDetector(
                key: const ValueKey('small'),
                onTap: widget.onTapCollapse,
                child: widget.expandWidget,
              )
            : GestureDetector(
                key: const ValueKey('big'),
                onTap: widget.onTapExpand,
                child: widget.collapseWidget,
              ),
      );
}
