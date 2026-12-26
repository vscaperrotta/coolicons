import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../example/lib/main.dart';

void main() {
  testWidgets('gallery handles a zero-sized first frame', (tester) async {
    tester.view.physicalSize = Size.zero;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const CooliconsGallery());
    expect(tester.takeException(), isNull);
    tester.view.physicalSize = const Size(1080, 2424);
    tester.view.devicePixelRatio = 2.625;
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('1918 icons'), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
  });

  testWidgets('gallery controls fit a 360 logical pixel viewport',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 2424);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CooliconsGallery());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('40%'), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
  });
}
