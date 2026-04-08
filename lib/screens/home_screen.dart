import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/notification_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _token = 'Loading token...';
  final List<Map<String, String>> _notifications = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeNotifications();
  }

  Future<void> _initializeNotifications() async {
    // Listen for incoming notifications
    NotificationService.instance.onNotificationReceived =
        (String title, String body) {
      setState(() {
        _notifications.insert(0, {
          'title': title,
          'body': body,
          'time': TimeOfDay.now().format(context),
        });
      });

      // Show popup dialog
      _showNotificationDialog(title, body);
    };

    // Initialize the notification service
    await NotificationService.instance.initialize();

    setState(() {
      _token = NotificationService.instance.deviceToken ??
          'Token not available';
      _isLoading = false;
    });
  }

  void _showNotificationDialog(String title, String body) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.notifications_active,
            color: Color(0xFFFF6F00), size: 40),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        content: Text(body),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6F00),
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _copyToken() {
    Clipboard.setData(ClipboardData(text: _token));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Token copied to clipboard!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'FCM Notifications',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Token Card
                  Card(
                    color: const Color(0xFFFFF3E0),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.key, color: Color(0xFFFF6F00)),
                              SizedBox(width: 8),
                              Text(
                                'Device FCM Token',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.orange.shade200),
                            ),
                            child: Text(
                              _token,
                              style: const TextStyle(
                                fontSize: 11,
                                fontFamily: 'monospace',
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _copyToken,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFF6F00),
                                foregroundColor: Colors.white,
                              ),
                              icon: const Icon(Icons.copy),
                              label: const Text('Copy Token'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Notifications List
                  Row(
                    children: [
                      const Icon(Icons.notifications,
                          color: Color(0xFFFF6F00)),
                      const SizedBox(width: 8),
                      const Text(
                        'Received Notifications',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const Spacer(),
                      if (_notifications.isNotEmpty)
                        TextButton(
                          onPressed: () =>
                              setState(() => _notifications.clear()),
                          child: const Text('Clear all'),
                        ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  if (_notifications.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Column(
                        children: [
                          Icon(Icons.notifications_none,
                              size: 48, color: Colors.grey),
                          SizedBox(height: 12),
                          Text(
                            'No notifications yet.\nSend one from Firebase Console!',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _notifications.length,
                      itemBuilder: (context, index) {
                        final notif = _notifications[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundColor: Color(0xFFFF6F00),
                              child: Icon(Icons.notifications,
                                  color: Colors.white, size: 20),
                            ),
                            title: Text(
                              notif['title'] ?? '',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(notif['body'] ?? ''),
                            trailing: Text(
                              notif['time'] ?? '',
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.grey),
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
    );
  }
}