import 'package:flutter_test/flutter_test.dart';

import 'package:remidi_pab/main.dart';


void main() {


  testWidgets('SpaceNews app test', (WidgetTester tester) async {


    await tester.pumpWidget(
      const SpaceNewsApp()
    );


    expect(
      find.text("SpaceNews Core"),
      findsOneWidget
    );


  });


}