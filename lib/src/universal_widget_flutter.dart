import 'flutter_stub.dart' if(dart.library.ui) 'package:flutter/widgets.dart' as flt;

import 'universal_widget.dart';

extension UWidgetToFlutter on UWidget {
  flt.Widget toFlutter() {
    return flt.Builder(
      builder: (context) {
        flt.Widget build(UWidget widget) {
          return switch (widget) {
            URenderWidget() => widget.buildWidget(context),
            UStatelessWidget() => build(widget.build()),
          };
        }

        return build(this);
      },
    );
  }
}

extension UWidgetsToFlutter on List<UWidget> {
  List<flt.Widget> toFlutter() {
    return [for (var widget in this) widget.toFlutter()];
  }
}
