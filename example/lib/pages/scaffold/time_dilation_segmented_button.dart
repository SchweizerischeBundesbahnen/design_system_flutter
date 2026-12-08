import 'package:flutter/semantics.dart';
import 'package:flutter_design_system_mobile_example/native_app.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

/// Selects the time dilation of the example app, so that component animations can be reviewed in slow motion.
class TimeDilationSegmentedButton extends StatelessWidget {
  const TimeDilationSegmentedButton({super.key});

  static const dilationFactor = [1.0, 2.0, 5.0, 10.0];

  @override
  Widget build(BuildContext context) {
    return SBBSegmentedButton<double>(
      segments: [
        for (final factor in dilationFactor)
          SBBButtonSegment(
            value: factor,
            labelText: '${_formatRate(1.0 / factor)}×',
            semanticLabel: AttributedString(
              factor == 1.0 ? 'Animation speed normal' : 'Animation speed ${factor.toInt()} times slower',
            ),
          ),
      ],
      onSelectionChanged: (value) {
        Provider.of<AppState>(context, listen: false).updateTimeDilationFactor(value);
      },
      selected: Provider.of<AppState>(context).timeDilationFactor,
    );
  }

  /// Formats the rate without trailing zeros, e.g. 1.0 → "1", 0.5 → "0.5".
  static String _formatRate(double rate) => rate == rate.roundToDouble() ? rate.toInt().toString() : rate.toString();
}
