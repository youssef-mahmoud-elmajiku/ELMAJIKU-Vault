import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _fingerprintEnabled = true;
  bool _screenCaptureProtection = true;
  double _autoLockMinutes = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات والأمان'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text('الأمان', style: TextStyle(color: Color(0xFF00E5FF), fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          SwitchListTile(
            title: const Text('استخدام البصمة للفتح'),
            subtitle: const Text('فتح الخزنة باستخدام بصمة الإصبع أو الوجه'),
            value: _fingerprintEnabled,
            onChanged: (val) => setState(() => _fingerprintEnabled = val),
          ),
          SwitchListTile(
            title: const Text('حماية لقطات الشاشة'),
            subtitle: const Text('منع أخذ لقطات أو تسجيل الشاشة داخل التطبيق'),
            value: _screenCaptureProtection,
            onChanged: (val) => setState(() => _screenCaptureProtection = val),
          ),
          ListTile(
            title: const Text('تغيير كلمة المرور'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // TODO: Implement change password flow
            },
          ),
          const Divider(),
          const SizedBox(height: 16),
          const Text('القفل التلقائي', style: TextStyle(color: Color(0xFF00E5FF), fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text('قفل الخزنة بعد ${_autoLockMinutes.toInt()} دقائق من عدم النشاط'),
          Slider(
            value: _autoLockMinutes,
            min: 1,
            max: 30,
            divisions: 29,
            label: '${_autoLockMinutes.toInt()} دقيقة',
            onChanged: (val) => setState(() => _autoLockMinutes = val),
          ),
          const Divider(),
          const SizedBox(height: 16),
          const Text('البيانات والمظهر', style: TextStyle(color: Color(0xFF00E5FF), fontWeight: FontWeight.bold)),
          ListTile(
            title: const Text('المظهر'),
            subtitle: const Text('داكن (افتراضي)'),
            trailing: const Icon(Icons.color_lens),
            onTap: () {},
          ),
          ListTile(
            title: const Text('مسح الذاكرة المؤقتة يدوياً'),
            subtitle: const Text('يتم المسح التلقائي عند قفل التطبيق'),
            trailing: const Icon(Icons.cleaning_services),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم مسح الذاكرة المؤقتة بنجاح')),
              );
            },
          ),
          const SizedBox(height: 32),
          OutlinedButton.icon(
            icon: const Icon(Icons.lock, color: Colors.redAccent),
            label: const Text('قفل الخزنة الآن', style: TextStyle(color: Colors.redAccent)),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.redAccent),
              padding: const EdgeInsets.all(16),
            ),
            onPressed: () {
              // TODO: Lock vault logic
            },
          )
        ],
      ),
    );
  }
}
