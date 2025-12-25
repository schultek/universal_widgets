import 'dart:convert';
import 'dart:io';
import 'package:data_assets/data_assets.dart';
import 'package:hooks/hooks.dart';
import 'package:record_use/record_use.dart';
import 'package:record_use/record_use_internal.dart';

final styleDefinitionId = Identifier(importUri: 'package:universal_widgets/src/styles.dart', name: 'StyleDefinition');

void main(List<String> arguments) {
  link(arguments, (config, output) async {
    final usesUri = config.recordedUsagesFile;
    if (usesUri == null) {
      return;
    }
    final usesJson = await File.fromUri(usesUri).readAsString();
    final uses = RecordedUsages.fromJson(jsonDecode(usesJson));

    final instances = uses.constantsOf(styleDefinitionId);

    StringBuffer cssBuffer = StringBuffer();

    for (final instance in instances) {
      final name = instance['name'] as String;
      final definition = instance['definition'] as String;
      final identifier = instance['identifier'] as String?;

      if (name.contains('{{v}}') && identifier != null) {
        final [uri, loc] = identifier.split('|');
        final [scope, idName] = loc.split('.');
        final id = Identifier(importUri:uri, name: idName, scope: scope);

        final args = uses.constArgumentsFor(id);
        for (final arg in args) {
          var val = arg.positional.single;
          if (val is Map) {
            val = val['value'];
          }
          final instantiatedName = name.replaceAll('{{v}}', val.toString().replaceAll('#', r'\#'));
          final instantiatedDefinition = definition.replaceAll('{{v}}', val.toString());
          cssBuffer.writeln('.$instantiatedName {');
          for (final line in instantiatedDefinition.split('\n')) {
            cssBuffer.writeln('  $line');
          }
          cssBuffer.writeln('}\n');
        }
        continue;
      }

      cssBuffer.writeln('.$name {');
      for (final line in definition.split('\n')) {
        cssBuffer.writeln('  $line');
      }
      cssBuffer.writeln('}\n');
    }

    final uri = config.outputDirectoryShared.resolve('styles.css');
    File.fromUri(uri)
      ..createSync(recursive: true)
      ..writeAsStringSync(cssBuffer.toString());

    output.assets.data.add(DataAsset(package: 'universal_widgets', name: 'styles.css', file: uri));
  });
}
