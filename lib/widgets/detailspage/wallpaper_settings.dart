import 'package:flutter/material.dart';
import '../../utils/theme/app_theme.dart';

class WallpaperSettings extends StatefulWidget {
  const WallpaperSettings({super.key});

  @override
  State<WallpaperSettings> createState() => _WallpaperSettingsState();
}

class _WallpaperSettingsState extends State<WallpaperSettings> {
  String selectedDisplayMode = 'Fit';
  bool autoRotation = true;
  bool lockWallpaper = false;
  bool syncAcrossDevices = false;
  bool activated = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: Row(
        children: [
          Expanded(
            flex: 1,
            child: Container(
              color: AppTheme.bg.withOpacity(0.4),
              child: const Center(
                child: Text(
                  'Wallpaper Preview',
                  style: TextStyle(color: Colors.white54),
                ),
              ),
            ),
          ),


          Expanded(
            flex: 1,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      'Wallpaper Setup',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Configure your wallpaper settings and enable auto-rotation',
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 30),


                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Activate Wallpaper',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600)),
                                SizedBox(height: 4),
                                Text(
                                  'Set the selected wallpaper as your desktop background',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: activated,
                            onChanged: (val) => setState(() {
                              activated = val;
                            }),
                            activeColor: Colors.white,
                            activeTrackColor: Colors.green,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      'Display mode',
                      style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 12),

                    _buildRadioOption('Fit', 'Scale to fit without cropping'),
                    _buildRadioOption('Fill', 'Scale to fill the entire screen'),
                    _buildRadioOption('Stretch', 'Stretch to fill the screen'),
                    _buildRadioOption('Tile', 'Repeat the image to fill the screen'),

                    const SizedBox(height: 30),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Auto - Rotation',
                                  style:
                                  TextStyle(fontWeight: FontWeight.w600)),
                              SizedBox(height: 4),
                              Text(
                                'Automatically change your wallpaper at regular intervals',
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: autoRotation,
                          onChanged: (val) => setState(() {
                            autoRotation = val;
                          }),
                          activeColor: Colors.white,
                          activeTrackColor: Colors.orange,
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      'Advanced Settings',
                      style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 12),

                    _buildCheckboxOption(
                        'Lock Wallpaper', lockWallpaper, 'Prevent accidental changes',
                            (val) {
                          setState(() => lockWallpaper = val!);
                        }),

                    _buildCheckboxOption('Sync Across Devices', syncAcrossDevices,
                        'Keep wallpaper consistent on all devices', (val) {
                          setState(() => syncAcrossDevices = val!);
                        }),

                    const SizedBox(height: 40),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: const Text('Cancel'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFBB03B),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 14),
                          ),
                          onPressed: () {},
                          child: const Text(
                            'Save Settings',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRadioOption(String title, String subtitle) {
    return InkWell(
      onTap: () => setState(() => selectedDisplayMode = title),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Radio<String>(
              value: title,
              groupValue: selectedDisplayMode,
              onChanged: (val) => setState(() => selectedDisplayMode = val!),
              activeColor: Colors.orange,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(subtitle, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔸 Helper for checkbox options
  Widget _buildCheckboxOption(
      String title, bool value, String subtitle, ValueChanged<bool?> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Checkbox(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.orange,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(subtitle, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}
