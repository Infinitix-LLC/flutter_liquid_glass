import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

void main() {
  testWidgets('FakeGlass can be pumped on shaderless platforms',
      (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: FakeGlass(
          settings: LiquidGlassSettings(
            blur: 0,
            saturation: 1,
            chromaticAberration: 0,
            lightIntensity: 0,
          ),
          shape: LiquidRoundedSuperellipse(borderRadius: 40),
          child: SizedBox.square(dimension: 100),
        ),
      ),
    );

    expect(find.byType(FakeGlass), findsOneWidget);
  });
}
