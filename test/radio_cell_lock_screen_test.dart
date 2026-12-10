import 'dart:io';
import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/radio_api.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/band_lock.dart';
import 'package:zlt_x28/models/cell_lock.dart';
import 'package:zlt_x28/models/cell_lock_5g.dart';
import 'package:zlt_x28/models/neighbor_cell.dart';
import 'package:zlt_x28/models/network_mode.dart';
import 'package:zlt_x28/models/network_signal.dart';
import 'package:zlt_x28/models/pci_scan.dart';
import 'package:zlt_x28/models/phy_cell_lock.dart';
import 'package:zlt_x28/models/plmn_lock.dart';
import 'package:zlt_x28/models/plmn_scan.dart';
import 'package:zlt_x28/models/sim_status.dart';
import 'package:zlt_x28/models/unlock_sim.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/views/radio/screens/radio_cell_lock_screen.dart';

class _FakeRadioApi extends RadioApi {
  _FakeRadioApi(super.client);

  @override
  Future<HttpResponse<NetworkSignal?>> getNetworkSignal() async {
    return HttpSuccess<NetworkSignal?>(const NetworkSignal());
  }

  @override
  Future<HttpResponse<NetworkMode?>> getNetworkMode() async {
    return HttpSuccess<NetworkMode?>(const NetworkMode());
  }

  @override
  Future<HttpResponse<BandLock?>> getBandLock() async {
    return HttpSuccess<BandLock?>(const BandLock());
  }

  @override
  Future<HttpResponse<NeighborCell?>> getNeighborCells() async {
    return HttpSuccess<NeighborCell?>(
      const NeighborCell(
        lteInfo: '1500,10,-90,-10,5;1600,20,-100,-12,3',
        nrInfo: '630000,111,-95,-8,10',
      ),
    );
  }

  @override
  Future<HttpResponse<PhyCellLock?>> getCellLock() async {
    return HttpSuccess<PhyCellLock?>(
      const PhyCellLock(
        lteLockSw: '1',
        lteLockFreq: '1500',
        lteLockPci: '10',
        nrLockSw: '0',
        lock4gFlag: '1',
        lock5gFlag: '0',
        freq: '1500',
        pci: '10',
      ),
    );
  }

  @override
  Future<HttpError?> setCellLock({required CellLock data}) async {
    return null;
  }

  @override
  Future<HttpError?> setCellLock5g({required CellLock5g data}) async {
    return null;
  }

  @override
  Future<HttpResponse<PciScan?>> scanNeighborCells({
    bool scanAll = false,
  }) async {
    return HttpSuccess<PciScan?>(
      const PciScan(
        pcid4g: '10,20,30',
        rsrp4g: '-90,-100,-110',
        earfcn4g: '1500,1600,1700',
        eci: '1001,1002,1003',
        pcid5g: '111,222',
        rsrp5g: '-95,-105',
        earfcn5g: '630000,641000',
        nci: '2001,2002',
      ),
    );
  }

  @override
  Future<HttpResponse<PlmnScan?>> getPlmnScanList() async {
    return HttpSuccess<PlmnScan?>(const PlmnScan(entries: <PlmnEntry>[]));
  }

  @override
  Future<HttpResponse<PlmnLock?>> getPlmnLock() async {
    return HttpSuccess<PlmnLock?>(const PlmnLock());
  }

  @override
  Future<HttpResponse<SimStatus?>> getSimStatus() async {
    return HttpSuccess<SimStatus?>(const SimStatus());
  }

  @override
  Future<HttpResponse<UnlockSim?>> getUnlockSim() async {
    return HttpSuccess<UnlockSim?>(const UnlockSim());
  }
}

void main() {
  late Directory dir;
  setUp(() async {
    dir = Directory.systemTemp.createTempSync('zlt_cell_lock_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');
  });
  tearDown(() async {
    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  testWidgets('cell lock screen scan and add flow has no hit-test errors', (
    WidgetTester tester,
  ) async {

    tester.view.physicalSize = const Size(420, 700);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final client = BaseHttpClient(host: '127.0.0.1');
    final bloc = RadioBloc(radioApi: _FakeRadioApi(client));
    bloc.add(const RadioStarted());
    final index = ValueNotifier<int>(0);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: BlocProvider<RadioBloc>.value(
            value: bloc,
            child: ValueListenableBuilder<int>(
              valueListenable: index,
              builder: (context, value, child) {
                return IndexedStack(
                  index: value,
                  children: <Widget>[
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          index.value = 1;
                        },
                        child: const Text('go'),
                      ),
                    ),
                    const RadioCellLockScreen(),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle(const Duration(seconds: 5));
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('go'));
    await tester.pumpAndSettle(const Duration(seconds: 5));
    expect(tester.takeException(), isNull);
    expect(find.text('4G Locked Cell'), findsOneWidget);

    // Scroll down to the scan card and run a neighborhood scan.
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await tester.tap(find.text('Scan neighborhood cell'));
    await tester.pumpAndSettle(const Duration(seconds: 5));
    expect(tester.takeException(), isNull);
    expect(find.textContaining('PCI 10'), findsWidgets);

    // Add the first scanned 4G cell to the selected list.
    await tester.ensureVisible(find.text('Add').first);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await tester.tap(find.text('Add').first);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    expect(tester.takeException(), isNull);

    // Hover the edit button of a selected entry (IconButton with a
    // tooltip), then fling the list so the item leaves the cache extent
    // while hovered, then move the mouse again. This is the sequence
    // from the reported hit-test assertion.
    final gesture = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
    );
    await tester.drag(find.byType(ListView), const Offset(0, 600));
    await tester.pumpAndSettle(const Duration(seconds: 5));
    final editButton = find.byIcon(Icons.edit_outlined).first;
    await tester.ensureVisible(editButton);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    final editCenter = tester.getCenter(editButton);
    await gesture.moveTo(editCenter);
    await tester.pump(const Duration(milliseconds: 700));
    expect(tester.takeException(), isNull);
    await tester.fling(
      find.byType(ListView),
      const Offset(0, -1600),
      9000,
    );
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 16));
      await gesture.moveBy(const Offset(2, 0));
    }
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await gesture.moveBy(const Offset(10, 10));
    await tester.pump(const Duration(milliseconds: 100));
    await gesture.moveBy(const Offset(-10, -10));
    await tester.pumpAndSettle(const Duration(seconds: 5));
    expect(tester.takeException(), isNull);

    bloc.close();
    index.dispose();
  });
}
