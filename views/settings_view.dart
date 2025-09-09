import 'package:flutter/material.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});
  
  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool _notificationsEnabled = true;
  bool _darkTheme = false;
  final TextEditingController _emailController =
      TextEditingController(text: 'suga@gmail.com');

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }
  
  void _toggleNotifications(bool value) {
    setState(() {
      _notificationsEnabled = value;
    });
  }
  
  void _toggleTheme(bool? value) {
    setState(() {
      _darkTheme = value ?? false;
    });
    // TODO: Integrate theme change logic app-wide
  }

  void _signOut() {
    // TODO: Implement sign out logic
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Signed out successfully')),
    );
  }

  void _saveEmail() {
    // TODO: Save updated email to backend or local storage
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Email updated to: ${_emailController.text}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Account Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundImage:
                      NetworkImage('https://randomuser.me/api/portraits/men/1.jpg'),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Matr Kohler', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text('San Diego, CA', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const Divider(height: 40),
            const Text('Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            
            // Notifications toggle
            SwitchListTile(
              title: const Text('Enable Notifications'),
              value: _notificationsEnabled,
              onChanged: _toggleNotifications,
            ),
            
            // Theme toggle
            CheckboxListTile(
              title: const Text('Dark Theme'),
              value: _darkTheme,
              onChanged: _toggleTheme,
              controlAffinity: ListTileControlAffinity.leading,
            ),
            
            // Email update
            const SizedBox(height: 12),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.save),
                  onPressed: _saveEmail,
                ),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            
            const SizedBox(height: 30),
            
            // Sign out button
            Center(
              child: ElevatedButton.icon(
                onPressed: _signOut,
                icon: const Icon(Icons.logout),
                label: const Text('Sign Out'),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent, padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
