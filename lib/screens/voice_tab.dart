import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_services.dart';
import '../models/voice_option.dart';
import '../navigation/instruction.dart';
import '../navigation/phrase_book.dart';
import '../services/voice_settings_controller.dart';
import '../widgets/app_button.dart';
import '../widgets/section_heading.dart';

class VoiceTab extends StatelessWidget {
  const VoiceTab({super.key});

  Widget _voiceTile(VoiceSettingsController c, int index, VoiceOption option) {
    final selected = c.value.voiceIndex == index;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => c.update(c.value.copyWith(voiceIndex: index)),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? AppColors.green : Colors.transparent,
              width: 2,
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                color: AppColors.green,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(option.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text(option.note, style: const TextStyle(fontSize: 13, color: AppColors.muted)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _toggle(String label, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        child: SwitchListTile(
          title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          value: value,
          onChanged: onChanged,
        ),
      ),
    );
  }

  Future<void> _preview(BuildContext context) async {
    final settings = AppServices.voiceSettings.value;
    final guide = AppServices.voice;
    final option = guide.options[settings.voiceIndex.clamp(0, guide.options.length - 1).toInt()];
    final phrases = PhraseBook.forLocale(option.locale);
    const sampleTurn = Instruction(0, TurnDirection.left, TurnSharpness.normal);

    await guide.speak(
      phrases.turnAhead(100, sampleTurn),
      voiceIndex: settings.voiceIndex,
      speed: settings.speed,
    );
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Playing the preview. If you hear nothing, check the phone’s text-to-speech voices.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppServices.voiceSettings;
    final options = AppServices.voice.options;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final s = controller.value;
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SectionHeading('Settings', 'Voice guide'),
            for (var i = 0; i < options.length; i++) _voiceTile(controller, i, options[i]),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Speed', style: TextStyle(fontWeight: FontWeight.w600)),
                      Text('${s.speed.toStringAsFixed(1)}x',
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  Slider(
                    value: s.speed.clamp(0.5, 1.5).toDouble(),
                    min: 0.5,
                    max: 1.5,
                    divisions: 10,
                    activeColor: AppColors.green,
                    onChanged: (v) => controller.update(s.copyWith(speed: v), save: false),
                    onChangeEnd: (v) => controller.update(controller.value.copyWith(speed: v)),
                  ),
                ],
              ),
            ),
            _toggle('Off-trail alerts', s.offTrailAlerts,
                (v) => controller.update(s.copyWith(offTrailAlerts: v))),
            _toggle('Announce every 100 m', s.announceEvery100,
                (v) => controller.update(s.copyWith(announceEvery100: v))),
            _toggle('Vibrate on turns', s.vibrateOnTurns,
                (v) => controller.update(s.copyWith(vibrateOnTurns: v))),
            const SizedBox(height: 10),
            AppButton('Preview voice', onPressed: () => _preview(context)),
          ],
        );
      },
    );
  }
}
