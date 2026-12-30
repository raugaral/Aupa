import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// A rounded area of the main window.
class PanelBox extends StatelessWidget {
  const PanelBox({
    super.key,
    required this.child,
    this.color = Colors.white,
    this.padding = const EdgeInsets.fromLTRB(24, 20, 24, 20),
  });

  final Widget child;
  final Color color;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Material(
    color: color,
    borderRadius: BorderRadius.circular(20),
    child: Padding(padding: padding, child: child),
  );
}

/// The scrolling content of a tab. On very wide screens it stops growing and
/// stays in the middle.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.child});

  static const maxWidth = 1480.0;

  final Widget child;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
    child: Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    ),
  );
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.size = 20});

  final String text;
  final double size;

  @override
  Widget build(BuildContext context) =>
      Semantics(header: true, child: Text(text, style: heading(size)));
}

/// Two columns when there is room, one below the other when there is not.
class TwoColumns extends StatelessWidget {
  const TwoColumns({
    super.key,
    required this.main,
    required this.side,
    this.breakpoint = 860,
    this.sideWidth = 360,
    this.stretch = false,
  });

  final Widget main;
  final Widget side;
  final double breakpoint;
  final double sideWidth;

  /// Makes both columns as tall as the taller one.
  final bool stretch;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      if (box.maxWidth < breakpoint) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [main, const SizedBox(height: 20), side],
        );
      }
      final row = Row(
        crossAxisAlignment: stretch
            ? CrossAxisAlignment.stretch
            : CrossAxisAlignment.start,
        children: [
          Expanded(child: main),
          const SizedBox(width: 20),
          SizedBox(width: sideWidth, child: side),
        ],
      );
      return stretch ? IntrinsicHeight(child: row) : row;
    },
  );
}
