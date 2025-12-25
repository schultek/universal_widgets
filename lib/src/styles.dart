import 'package:meta/meta.dart';

class Styles {
  @RecordUse()
  @StyleDefinition('column', 'display: flex;\nflex-direction: column;\n--width-factor: 0;\n--height-factor: 1;')
  static String column() => 'column';
}

@RecordUse()
class StyleDefinition {

  const StyleDefinition(this.name, this.definition, [this.identifier]);

  final String name;
  final String definition;
  final String? identifier;
}
