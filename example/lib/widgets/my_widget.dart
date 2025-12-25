import 'package:universal_widgets/universal_widgets.dart';

class MyUniversalWidget extends UStatelessWidget {
  const MyUniversalWidget();

  @override
  UWidget build() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center(),
      crossAxisAlignment: CrossAxisAlignment.center(),
      spacing: .n(20),
      children: [
        Text(
          'Hello ${kIsFlutter ? 'Flutter' : 'Jaspr'}!',
          style: TextStyle(.color(Color.red)),
        ),
        Container(
          decoration: BoxDecoration(.color(Color.blue)),
          child: Text('This works on Flutter and Jaspr!'),
        ),
      ],
    );
  }
}
