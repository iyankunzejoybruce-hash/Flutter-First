import 'package:flutter/material.dart';
import '../main.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = ValueNotifierTheme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Mon Profil')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12'),
            ),
            const SizedBox(height: 12),
            const Text(
              'IYANKUNZE Jb Developer',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Text('@iyankunzejb_dev', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            SwitchListTile(
              title: const Text('Thème Sombre'),
              value: themeNotifier.value == ThemeMode.dark,
              onChanged: (val) {
                themeNotifier.value = val ? ThemeMode.dark : ThemeMode.light;
              },
            ),
          ],
        ),
      ),
    );
  }
}