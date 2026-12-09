import 'package:flutter_design_system_mobile_example/pages/scaffold/time_dilation_segmented_button.dart';
import 'package:flutter_design_system_mobile_example/pages/scaffold/theme_context_dropdown.dart';
import 'package:flutter_design_system_mobile_example/pages/scaffold/theme_mode_segmented_button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

class ThemeSliverHeaderbox extends StatelessWidget {
  const ThemeSliverHeaderbox({super.key});

  @override
  Widget build(BuildContext context) {
    return SBBSliverHeaderBox(
      padding: .all(SBBSpacing.xSmall),
      body: Row(
        children: [
          SizedBox(
            width: 150,
            child: ThemeContextDropdown(),
          ),
          Expanded(child: ThemeModeSegmentedButton()),
        ],
      ),
      flap: GestureDetector(
        behavior: .opaque,
        onTap: () => _showAdvancedSettings(context),
        child: SBBHeaderBoxFlap(
          labelText: 'Advanced Settings',
          trailing: SizedOverflowBox(
            size: const Size(54, 24),
            alignment: .centerRight,
            child: SBBTertiaryButtonSmall(
              iconData: SBBIcons.controls_small,
              onPressed: () => _showAdvancedSettings(context),
            ),
          ),
        ),
      ),
    );
  }

  void _showAdvancedSettings(BuildContext context) {
    final colorScheme = Theme.of(context).sbbBaseStyle.colorScheme;
    showSBBBottomSheet(
      context: context,
      titleText: 'Advanced Settings',
      body: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .start,
        spacing: SBBSpacing.xSmall,
        children: [
          Text(
            'Animation Speed',
            style: TextStyle(color: colorScheme.textSecondary),
          ),
          TimeDilationSegmentedButton(),
        ],
      ),
    );
  }
}
