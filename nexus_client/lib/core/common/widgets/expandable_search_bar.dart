import 'package:flutter/material.dart';

class ExpandableSearchBar extends StatefulWidget {
  final FocusNode focusNode;
  final TextEditingController controller;
  final String hintText;
  final VoidCallback? onSearchToggle;
  final VoidCallback? onClose;

  const ExpandableSearchBar({
    super.key,
    required this.focusNode,
    required this.controller,
    this.hintText = 'جستجو...',
    this.onSearchToggle,
    this.onClose,
  });

  @override
  State<ExpandableSearchBar> createState() => _ExpandableSearchBarState();
}

class _ExpandableSearchBarState extends State<ExpandableSearchBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _isExpanded = false;
  final double _collapsedWidth = 56.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  void _toggleSearch() {
    if (_controller.isAnimating) return;

    setState(() {
      _isExpanded = !_isExpanded;
    });

    if (_isExpanded) {
      _controller.forward().then((_) {
        if (mounted && _isExpanded) {
          widget.focusNode.requestFocus();
        }
      });
      widget.onSearchToggle?.call();
    } else {
      widget.focusNode.unfocus();
      _controller.reverse();
      widget.controller.clear();
      widget.onClose?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double availableWidth = constraints.maxWidth;

        final Animation<double> widthAnimation =
            Tween<double>(begin: _collapsedWidth, end: availableWidth).animate(
              CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
            );

        final Animation<double> iconMoveAnimation =
            Tween<double>(
              begin: 0.0,
              end: availableWidth - _collapsedWidth - 16,
            ).animate(
              CurvedAnimation(
                parent: _controller,
                curve: const Interval(0.0, 0.7, curve: Curves.easeInOut),
              ),
            );

        final Animation<double> textFieldFadeAnimation =
            Tween<double>(begin: 0.0, end: 1.0).animate(
              CurvedAnimation(
                parent: _controller,
                curve: const Interval(0.3, 1, curve: Curves.easeIn),
              ),
            );

        final Animation<double> movingIconFadeAnimation =
            Tween<double>(begin: 1.0, end: 0.0).animate(
              CurvedAnimation(
                parent: _controller,
                curve: const Interval(0.5, 0.8, curve: Curves.easeOut),
              ),
            );

        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return SizedBox(
              width: widthAnimation.value,
              height: 56.0,
              child: Stack(
                alignment: AlignmentDirectional.centerEnd,
                children: [
                  if (_controller.value > 0.0 && _controller.value < 0.8)
                    Positioned(
                      left: iconMoveAnimation.value,
                      child: Opacity(
                        opacity: movingIconFadeAnimation.value,
                        child: IconButton(
                          icon: Icon(
                            Icons.search,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          onPressed: null,
                        ),
                      ),
                    ),

                  if (!_isExpanded && _controller.value == 0.0)
                    Positioned(
                      left: 0,
                      child: IconButton(
                        icon: Icon(
                          Icons.search,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        onPressed: _toggleSearch,
                      ),
                    ),

                  if (_controller.value > 0.3)
                    Positioned.fill(
                      child: Opacity(
                        opacity: textFieldFadeAnimation.value,
                        child: TextField(
                          controller: widget.controller,
                          focusNode: widget.focusNode,
                          textDirection: TextDirection.rtl,
                          keyboardType: TextInputType.name,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                          cursorColor: Theme.of(context).colorScheme.primary,
                          decoration: InputDecoration(
                            prefixIcon: Icon(
                              Icons.search,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            suffixIcon: IconButton(
                              onPressed: _toggleSearch,
                              icon: Icon(
                                Icons.close,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                            hintText: widget.hintText,
                            hintStyle: TextStyle(
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: 0.6),
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
