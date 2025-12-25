import 'package:meta/meta.dart';

import 'flutter_stub.dart' if (dart.library.ui) 'package:flutter/material.dart' as flt;
import 'package:jaspr/dom.dart' as dom;
import 'package:jaspr/jaspr.dart' as jsp;

import 'styles.dart';
import 'universal_widget.dart';
import 'universal_widget_flutter.dart';
import 'universal_widget_jaspr.dart';

class Column extends URenderWidget {
  const Column({
    this.mainAxisSize,
    this.mainAxisAlignment,
    this.crossAxisAlignment,
    this.spacing,
    this.children = const [],
  });

  final MainAxisAlignment? mainAxisAlignment;
  final CrossAxisAlignment? crossAxisAlignment;
  final MainAxisSize? mainAxisSize;
  final Spacing? spacing;
  final List<UWidget> children;

  @override
  flt.Widget buildWidget(flt.BuildContext context) {
    return flt.Column(
      mainAxisSize: switch (mainAxisSize?.value) {
        'size-min' => flt.MainAxisSize.min,
        'size-max' => flt.MainAxisSize.max,
        _ => flt.MainAxisSize.max,
      },
      mainAxisAlignment: switch (mainAxisAlignment?.value) {
        'justify-start' => flt.MainAxisAlignment.start,
        'justify-end' => flt.MainAxisAlignment.end,
        'justify-center' => flt.MainAxisAlignment.center,
        'justify-between' => flt.MainAxisAlignment.spaceBetween,
        'justify-around' => flt.MainAxisAlignment.spaceAround,
        'justify-evenly' => flt.MainAxisAlignment.spaceEvenly,
        _ => flt.MainAxisAlignment.start,
      },
      crossAxisAlignment: switch (crossAxisAlignment?.value) {
        'align-start' => flt.CrossAxisAlignment.start,
        'align-end' => flt.CrossAxisAlignment.end,
        'align-center' => flt.CrossAxisAlignment.center,
        'align-stretch' => flt.CrossAxisAlignment.stretch,
        'align-baseline' => flt.CrossAxisAlignment.baseline,
        _ => flt.CrossAxisAlignment.center,
      },
      spacing: spacing?._n.toDouble() ?? 0.0,
      children: children.toFlutter(),
    );
  }

  @override
  jsp.Component buildComponent(jsp.BuildContext context) {
    return dom.div(
      classes: [
        Styles.column(),
        ?mainAxisSize?.value,
        ?mainAxisAlignment?.value,
        ?crossAxisAlignment?.value,
        ?spacing?._value,
      ].join(' '),
      children.toJaspr(),
    );
  }
}

class MainAxisSize {
  MainAxisSize._(this.value);

  final String value;

  @RecordUse()
  @StyleDefinition('size-min', 'min-width: 0;\nmin-height: 0;')
  static MainAxisSize min() => MainAxisSize._('size-min');

  @RecordUse()
  @StyleDefinition(
    'size-max',
    'min-width: calc(var(--width-factor) * 100%);\nmin-height: calc(var(--height-factor) * 100%);',
  )
  static MainAxisSize max() => MainAxisSize._('size-max');
}

class MainAxisAlignment {
  MainAxisAlignment._(this.value);

  final String value;

  @RecordUse()
  @StyleDefinition('justify-start', 'justify-content: flex-start;')
  static MainAxisAlignment start() => MainAxisAlignment._('justify-start');

  @RecordUse()
  @StyleDefinition('justify-end', 'justify-content: flex-end;')
  static MainAxisAlignment end() => MainAxisAlignment._('justify-end');

  @RecordUse()
  @StyleDefinition('justify-center', 'justify-content: center;')
  static MainAxisAlignment center() => MainAxisAlignment._('justify-center');

  @RecordUse()
  @StyleDefinition('justify-between', 'justify-content: space-between;')
  static MainAxisAlignment spaceBetween() => MainAxisAlignment._('justify-between');

  @RecordUse()
  @StyleDefinition('justify-around', 'justify-content: space-around;')
  static MainAxisAlignment spaceAround() => MainAxisAlignment._('justify-around');

  @RecordUse()
  @StyleDefinition('justify-evenly', 'justify-content: space-evenly;')
  static MainAxisAlignment spaceEvenly() => MainAxisAlignment._('justify-evenly');
}

class CrossAxisAlignment {
  CrossAxisAlignment._(this.value);

  final String value;

  @RecordUse()
  @StyleDefinition('align-start', 'align-items: flex-start;')
  static CrossAxisAlignment start() => CrossAxisAlignment._('align-start');

  @RecordUse()
  @StyleDefinition('align-end', 'align-items: flex-end;')
  static CrossAxisAlignment end() => CrossAxisAlignment._('align-end');

  @RecordUse()
  @StyleDefinition('align-center', 'align-items: center;')
  static CrossAxisAlignment center() => CrossAxisAlignment._('align-center');

  @RecordUse()
  @StyleDefinition('align-stretch', 'align-items: stretch;')
  static CrossAxisAlignment stretch() => CrossAxisAlignment._('align-stretch');

  @RecordUse()
  @StyleDefinition('align-baseline', 'align-items: baseline;')
  static CrossAxisAlignment baseline() => CrossAxisAlignment._('align-baseline');
}

class Spacing {
  Spacing._(this._n);
  final int _n;

  @RecordUse()
  @StyleDefinition('gap-{{v}}', 'gap: {{v}}px;', 'package:universal_widgets/src/widgets.dart|Spacing.n')
  static Spacing n(int n) => Spacing._(n);

  String get _value => 'gap-$_n';
}

class Text extends URenderWidget {
  const Text(this.data, {this.style});

  final String data;
  final TextStyle? style;

  @override
  jsp.Component buildComponent(jsp.BuildContext context) {
    return dom.span(classes: style?.toClasses(), [.text(data)]);
  }

  @override
  flt.Widget buildWidget(flt.BuildContext context) {
    return flt.Text(data, style: style?.toFlutter());
  }
}

class Color {
  const Color(this.value);

  final String value;

  static const Color red = Color('red');
  static const Color green = Color('green');
  static const Color blue = Color('#2196F3');
  static const Color white = Color('white');
  static const Color black = Color('black');

  flt.Color toFlutter() {
    return switch (value) {
      'red' => flt.Colors.red,
      'green' => flt.Colors.green,
      '#2196F3' => flt.Colors.blue,
      'white' => flt.Colors.white,
      'black' => flt.Colors.black,
      _ => flt.Colors.black,
    };
  }
}

class TextStyle {
  TextStyle([this.prop1]);

  final TextStyleProp? prop1;

  flt.TextStyle toFlutter() {
    final color = prop1?._color;
    return flt.TextStyle(color: color?.toFlutter());
  }

  String toClasses() {
    final classes = <String>[];
    final color = prop1?._color;
    if (color != null) {
      classes.add('text-color-${color.value}');
    }
    return classes.join(' ');
  }
}

class TextStyleProp {
  TextStyleProp({Color? color}) : _color = color;

  final Color? _color;

  @RecordUse()
  @StyleDefinition(
    'text-color-{{v}}',
    'color: {{v}};',
    'package:universal_widgets/src/widgets.dart|TextStyleProp.color',
  )
  static TextStyleProp color(Color color) => TextStyleProp(color: color);
}

class BoxDecoration {
  BoxDecoration([this.prop1]);

  final BoxDecorationProp? prop1;

  flt.Decoration toFlutter() {
    final color = prop1?._color;
    return flt.BoxDecoration(color: color?.toFlutter());
  }

  String toClasses() {
    final classes = <String>[];
    final color = prop1?._color;
    if (color != null) {
      classes.add('bg-color-${color.value}');
    }
    return classes.join(' ');
  }
}

class BoxDecorationProp {
  BoxDecorationProp({Color? color}) : _color = color;

  final Color? _color;

  @RecordUse()
  @StyleDefinition(
    'bg-color-{{v}}',
    'background-color: {{v}};',
    'package:universal_widgets/src/widgets.dart|BoxDecorationProp.color',
  )
  static BoxDecorationProp color(Color color) => BoxDecorationProp(color: color);
}

class Container extends URenderWidget {
  const Container({this.decoration, this.child});

  final BoxDecoration? decoration;
  final UWidget? child;

  @override
  flt.Widget buildWidget(flt.BuildContext context) {
    return flt.Container(decoration: decoration?.toFlutter(), child: child?.toFlutter());
  }

  @override
  jsp.Component buildComponent(jsp.BuildContext context) {
    return dom.div(classes: decoration?.toClasses(), [?child?.toJaspr()]);
  }
}
