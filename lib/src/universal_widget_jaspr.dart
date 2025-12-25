import 'package:jaspr/jaspr.dart' as jsp;

import 'universal_widget.dart';

extension UWidgetToJaspr on UWidget {
  jsp.Component toJaspr() {
    return jsp.Builder(
      builder: (context) {
        jsp.Component build(UWidget widget) {
          return switch (widget) {
            URenderWidget() => widget.buildComponent(context),
            UStatelessWidget() => build(widget.build()),
          };
        }
        return build(this);
      },
    );
  }
}

extension UWidgetsToJaspr on List<UWidget> {
  List<jsp.Component> toJaspr() {
    return [for (var widget in this) widget.toJaspr()];
  }
}
