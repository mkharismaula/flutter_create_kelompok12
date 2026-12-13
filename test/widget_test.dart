import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:kelompok12_activities_intents/main.dart';

void main() {
  testWidgets('Inisialisasi menampilkan 4 tiket inspeksi dan log [INIT]', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const InspeksiNavigasiApp());
    await tester.pumpAndSettle();

    expect(find.text('Kelompok 12: Activities & Intents'), findsOneWidget);
    expect(
      find.text('[INIT] Dataset INSP-101..INSP-104 dimuat ke state awal.'),
      findsOneWidget,
    );

    final ticketListScrollable = find.byType(Scrollable).first;
    expect(find.text('INSP-101 • Gudang Utama Blok A'), findsOneWidget);
    expect(find.text('INSP-102 • Area Produksi Lantai 2'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('INSP-103 • Ruang Server & Genset'),
      150,
      scrollable: ticketListScrollable,
    );
    await tester.pumpAndSettle();
    expect(find.text('INSP-103 • Ruang Server & Genset'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('INSP-104 • Pos Keamanan Gerbang Timur'),
      150,
      scrollable: ticketListScrollable,
    );
    await tester.pumpAndSettle();
    expect(find.text('INSP-104 • Pos Keamanan Gerbang Timur'), findsOneWidget);
  });

  testWidgets('TC-01: Skenario A mengubah dropdown lalu pop tanpa result', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const InspeksiNavigasiApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Uji Skenario A').first);
    await tester.pumpAndSettle();

    expect(find.text('Detail INSP-101'), findsOneWidget);
    expect(
      find.text(
        'Mode Aktif: Skenario A (MaterialPageRoute - Tanpa Return Value)',
      ),
      findsOneWidget,
    );

    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Terverifikasi').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Simpan & Pop Tanpa Result (Skenario A)'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        '[SKENARIO A] Kembali ke DaftarTiketPage. Nilai balik = null | Status di daftar tetap: Pending',
      ),
      findsOneWidget,
    );

    final insp101Card = find.ancestor(
      of: find.text('INSP-101 • Gudang Utama Blok A'),
      matching: find.byType(Card),
    );
    expect(
      find.descendant(of: insp101Card, matching: find.text('Pending')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: insp101Card, matching: find.text('Terverifikasi')),
      findsNothing,
    );
  });

  testWidgets(
    'TC-02: Skenario B mengembalikan result lalu reset mengembalikan state awal',
    (WidgetTester tester) async {
      await tester.pumpWidget(const InspeksiNavigasiApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Uji Skenario B').first);
      await tester.pumpAndSettle();

      expect(find.text('Detail INSP-101'), findsOneWidget);
      expect(
        find.text('Mode Aktif: Skenario B (Named Route + Return Result)'),
        findsOneWidget,
      );

      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Terverifikasi').last);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Simpan & Kembalikan Result (Skenario B)'));
      await tester.pumpAndSettle();

      expect(
        find.text(
          '[SKENARIO B] Hasil diterima (INSP-101) -> Status di daftar terbarui menjadi: Terverifikasi',
        ),
        findsOneWidget,
      );

      final insp101Card = find.ancestor(
        of: find.text('INSP-101 • Gudang Utama Blok A'),
        matching: find.byType(Card),
      );
      expect(
        find.descendant(of: insp101Card, matching: find.text('Terverifikasi')),
        findsOneWidget,
      );

      await tester.tap(find.byIcon(Icons.refresh));
      await tester.pumpAndSettle();

      expect(
        find.text('[INIT] Dataset INSP-101..INSP-104 dimuat ke state awal.'),
        findsOneWidget,
      );
      expect(
        find.textContaining('[SKENARIO B] Hasil diterima'),
        findsNothing,
      );
      expect(
        find.descendant(of: insp101Card, matching: find.text('Pending')),
        findsOneWidget,
      );
    },
  );

  testWidgets('TC-03: Skenario B dibatalkan via tombol Back menghasilkan result null', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const InspeksiNavigasiApp());
    await tester.pumpAndSettle();

    final insp102Title = find.text('INSP-102 • Area Produksi Lantai 2');
    await tester.scrollUntilVisible(
      insp102Title,
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    final insp102Card = find.ancestor(
      of: insp102Title,
      matching: find.byType(Card),
    );
    final buttonB2 = find.descendant(
      of: insp102Card,
      matching: find.text('Uji Skenario B'),
    );
    await tester.ensureVisible(buttonB2);
    await tester.pumpAndSettle();
    await tester.tap(buttonB2);
    await tester.pumpAndSettle();

    expect(find.text('Detail INSP-102'), findsOneWidget);

    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Terverifikasi').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    expect(
      find.text('[SKENARIO B] Layar ditutup tanpa perubahan (result = null).'),
      findsOneWidget,
    );

    expect(
      find.descendant(of: insp102Card, matching: find.text('Pending')),
      findsOneWidget,
    );
  });

  testWidgets('Uji anti-overflow pada layar sempit 360x640', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const InspeksiNavigasiApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    final insp104Title = find.text('INSP-104 • Pos Keamanan Gerbang Timur');
    await tester.scrollUntilVisible(
      insp104Title,
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    final insp104Card = find.ancestor(
      of: insp104Title,
      matching: find.byType(Card),
    );
    final buttonB104 = find.descendant(
      of: insp104Card,
      matching: find.text('Uji Skenario B'),
    );
    await tester.ensureVisible(buttonB104);
    await tester.pumpAndSettle();
    await tester.tap(buttonB104);
    await tester.pumpAndSettle();

    expect(find.text('Detail INSP-104'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
