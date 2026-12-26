import 'package:material_ui/material_ui.dart';

/// A full-screen route that appears to "fly out" of the button that opened
/// it, instead of the generic slide-up of a modal bottom sheet.
///
/// Pass the [GlobalKey] attached to the trigger button (e.g. the FAB); on
/// push, the incoming page scales and fades in from that button's on-screen
/// position, morphing outward into the full sheet — the amount/currency/
/// reference form is meant to feel like it *is* the button, expanded.
class FlyFromRectRoute<T> extends PageRouteBuilder<T> {
  FlyFromRectRoute({
    required GlobalKey sourceKey,
    required WidgetBuilder builder,
  }) : super(
          opaque: false,
          barrierDismissible: true,
          barrierColor: Colors.black.withValues(alpha: 0.55),
          transitionDuration: const Duration(milliseconds: 380),
          reverseTransitionDuration: const Duration(milliseconds: 260),
          // A plain PageRouteBuilder — unlike MaterialPageRoute — doesn't
          // wrap its content in a Material ancestor. PaymentSheet has no
          // Scaffold of its own (it's a floating sheet, not a full page), so
          // every Material-dependent descendant (TextFormField, InkWell,
          // DropdownButtonFormField, ...) would throw "No Material widget
          // found" without this.
          pageBuilder: (context, animation, secondaryAnimation) => Material(
            type: MaterialType.transparency,
            child: builder(context),
          ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
            final origin = _originAlignment(sourceKey);
            return FadeTransition(
              opacity: CurvedAnimation(parent: animation, curve: const Interval(0, 0.4)),
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.1, end: 1).animate(curved),
                alignment: origin,
                child: child,
              ),
            );
          },
        );

  /// Converts the button's global screen position into an [Alignment]
  /// (-1..1 on each axis) relative to the full screen, so the scale
  /// transition originates exactly where the button sits.
  static Alignment _originAlignment(GlobalKey key) {
    final renderObject = key.currentContext?.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.attached) {
      return Alignment.bottomCenter;
    }
    final size = renderObject.size;
    final topLeft = renderObject.localToGlobal(Offset.zero);
    final center = topLeft + Offset(size.width / 2, size.height / 2);

    final screen = WidgetsBinding.instance.platformDispatcher.views.first.physicalSize /
        WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;

    final dx = (center.dx / screen.width) * 2 - 1;
    final dy = (center.dy / screen.height) * 2 - 1;
    return Alignment(dx.clamp(-1.0, 1.0), dy.clamp(-1.0, 1.0));
  }
}
