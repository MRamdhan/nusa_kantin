import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/main.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_detail.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_grid.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_list.dart';

void setUkuran(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('HP: NavigationBar + daftar ListView', (tester) async {
    setUkuran(tester, const Size(400, 800));

    await tester.pumpWidget(const NusaKantinApp());

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.byType(MenuList), findsOneWidget);
    expect(find.byType(MenuGrid), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Tablet: NavigationRail + grid + panel detail', (tester) async {
    setUkuran(tester, const Size(1000, 800));

    await tester.pumpWidget(const NusaKantinApp());

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byType(MenuGrid), findsOneWidget);
    expect(find.byType(MenuDetail), findsOneWidget);
    expect(find.byType(MenuList), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('HP landscape + teks 200%: tanpa overflow', (tester) async {
    setUkuran(tester, const Size(560, 320));
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(tester.platformDispatcher.clearAllTestValues);

    await tester.pumpWidget(const NusaKantinApp());

    // Tambah satu menu lalu buka halaman Pesanan.
    await tester.tap(find.byIcon(Icons.add_shopping_cart).first);
    await tester.pump(const Duration(seconds: 2));
    await tester.tap(find.byIcon(Icons.receipt_long_outlined));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}