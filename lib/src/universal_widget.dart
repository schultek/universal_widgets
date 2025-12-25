import 'flutter_stub.dart' if (dart.library.ui) 'package:flutter/widgets.dart' as flt;
import 'package:jaspr/jaspr.dart' as jsp;

sealed class UWidget {
  const UWidget();
}

abstract class UStatelessWidget extends UWidget {
  const UStatelessWidget();

  UWidget build();
}

abstract class URenderWidget extends UWidget {
  const URenderWidget();
  
  flt.Widget buildWidget(flt.BuildContext context);

  jsp.Component buildComponent(jsp.BuildContext context);
}

const bool kIsFlutter = bool.fromEnvironment('dart.library.ui');