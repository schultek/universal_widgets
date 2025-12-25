import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';
import 'package:universal_widgets/jaspr.dart';

import 'widgets/my_widget.dart';

void main() {
  Jaspr.initializeApp();

  runApp(MyApp());
}

class MyApp extends StatelessComponent {
  @override
  Component build(BuildContext context) {
    return Document(
      head: [link(href: 'styles.css', rel: 'stylesheet')],
      styles: [
        css.import('https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;700&display=swap'),
        css('body *').styles(boxSizing: .borderBox),
        css('body').styles(
          margin: .zero,
          padding: .zero,
          height: 100.vh,
          fontFamily: FontFamily.list([FontFamily('Roboto'), FontFamilies.sansSerif]),
          fontWeight: FontWeight.normal,
        ),
        css('body > *').styles(width: 100.percent, height: 100.percent),
      ],
      body: MyUniversalWidget().toJaspr(),
    );
  }
}
