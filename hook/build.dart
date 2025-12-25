import 'package:hooks/hooks.dart';

void main(List<String> arguments) {
  build(arguments, (config, output) async {
    // Apparently this needs to exist for the link hook to run.
  });
}
