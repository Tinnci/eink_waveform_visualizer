import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waveform_visualizer/main.dart';

void main() {
  // Define a desktop-like size for tests to prevent overflows
  const desktopSize = Size(1280, 800);

  testWidgets('App should load and show main screen components', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = desktopSize;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    // Build our app and trigger a frame.
    await tester.pumpWidget(const WaveformVisualizerApp());

    // Verify app title exists
    expect(find.text('E-Ink Waveform Visualizer'), findsOneWidget);

    // Verify Sidebar exists
    expect(find.text('Load Waveform File'), findsOneWidget);

    // Verify Tabs exist
    expect(find.text('Waveform'), findsOneWidget);
    expect(find.text('Hex'), findsOneWidget);
  });

  testWidgets('Switching tabs should work', (WidgetTester tester) async {
    tester.view.physicalSize = desktopSize;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const WaveformVisualizerApp());

    // Tap on Hex tab
    await tester.tap(find.text('Hex'));
    await tester.pumpAndSettle();

    // Verify we are on hex view (look for file status)
    expect(find.text('No file loaded'), findsAtLeastNWidgets(1));
  });
}
