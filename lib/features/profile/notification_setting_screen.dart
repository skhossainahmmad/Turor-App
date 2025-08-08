import 'package:flutter/material.dart';

class NotificationSettingScreen extends StatefulWidget {
  const NotificationSettingScreen({super.key});

  @override
  State<NotificationSettingScreen> createState() =>
      _NotificationSettingScreenState();
}

class _NotificationSettingScreenState extends State<NotificationSettingScreen> {
  bool _notificationsEnabled = true;
  bool _emailNotificationsEnabled = true;
  bool _appUpdateEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Handle back button press
          },
        ),
        title: const Text('Notification Setting'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            _buildNotificationTile(
              title: 'Notifications',
              value: _notificationsEnabled,
              onChanged: (bool value) {
                setState(() {
                  _notificationsEnabled = value;
                });
              },
            ),
            _buildNotificationTile(
              title: 'Notifications Via Email',
              value: _emailNotificationsEnabled,
              onChanged: (bool value) {
                setState(() {
                  _emailNotificationsEnabled = value;
                });
              },
            ),
            _buildNotificationTile(
              title: 'App update',
              value: _appUpdateEnabled,
              onChanged: (bool value) {
                setState(() {
                  _appUpdateEnabled = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 16)),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF00A98F),
            inactiveThumbColor: Colors.grey,
            inactiveTrackColor: Colors.grey.shade300,
            thumbIcon: MaterialStateProperty.resolveWith<Icon?>((
              Set<MaterialState> states,
            ) {
              if (states.contains(MaterialState.selected)) {
                return const Icon(
                  Icons.circle,
                  color: Colors.white,
                  size: 16.0,
                );
              }
              return null; // Use the default inactive thumb
            }),
          ),
        ],
      ),
    );
  }
}
