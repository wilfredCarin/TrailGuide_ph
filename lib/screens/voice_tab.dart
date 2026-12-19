import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_services.dart';
import '../widgets/app_button.dart';
import '../widgets/section_heading.dart';

class VoiceTab extends StatefulWidget {
  const VoiceTab({super.key});

  @override
  State<VoiceTab> createState() => _VoiceTabState();
}

class _VoiceTabState extends State<VoiceTab> {
  int voice = 0;
  double speed = 1.0;
  bool offTrail = true;
  bool every100 = false;
  bool vibrate = true;

  Widget _voiceTile(int i, String name, String note) {
    final selected = voice == i;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => setState(() => voice = i),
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text(note, style: const TextStyle(fontSize: 13, color: AppColors.muted)),
                ],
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

  Future<void> _preview() async {
    await AppServices.voice.speak(
      'Turn left at the fork',
      voiceIndex: voice,
      speed: speed,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Voice preview comes later with text-to-speech.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final options = AppServices.voice.options;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SectionHeading('Settings', 'Voice guide'),
        for (var i = 0; i < options.length; i++)
          _voiceTile(i, options[i].name, options[i].note),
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
                  Text('${speed.toStringAsFixed(1)}x',
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
              Slider(
                value: speed,
                min: 0.5,
                max: 1.5,
                divisions: 10,
                activeColor: AppColors.green,
                onChanged: (v) => setState(() => speed = v),
              ),
            ],
          ),
        ),
        _toggle('Off-trail alerts', offTrail, (v) => setState(() => offTrail = v)),
        _toggle('Announce every 100 m', every100, (v) => setState(() => every100 = v)),
        _toggle('Vibrate on turns', vibrate, (v) => setState(() => vibrate = v)),
        const SizedBox(height: 10),
        AppButton('Preview voice', onPressed: _preview),
      ],
    );
  }
}
