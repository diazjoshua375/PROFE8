import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

// Requirement 5: Implement both Material Design and Cupertino Widgets
class PlatformDemoWidget extends StatefulWidget {
  const PlatformDemoWidget({super.key});

  @override
  State<PlatformDemoWidget> createState() => _PlatformDemoWidgetState();
}

class _PlatformDemoWidgetState extends State<PlatformDemoWidget> {
  bool _isNotificationEnabled = true;
  bool _showMaterialDesign = true;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Platform Demo',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _showMaterialDesign = !_showMaterialDesign;
                    });
                  },
                  child:
                      Text(_showMaterialDesign ? 'Show iOS' : 'Show Android'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (_showMaterialDesign) ...[
              // Material Design Components
              Text(
                'Material Design (Android)',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.green,
                    ),
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                title: const Text('Push Notifications'),
                subtitle: const Text('Receive updates about your orders'),
                value: _isNotificationEnabled,
                onChanged: (bool value) {
                  setState(() {
                    _isNotificationEnabled = value;
                  });
                },
              ),
              const SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: () => _showMaterialDialog(context),
                icon: const Icon(Icons.info),
                label: const Text('Show Material Dialog'),
              ),
            ] else ...[
              // Cupertino Components
              Text(
                'Cupertino Design (iOS)',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                    ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Push Notifications',
                          style: TextStyle(fontSize: 16),
                        ),
                        Text(
                          'Receive updates about your orders',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  CupertinoSwitch(
                    value: _isNotificationEnabled,
                    onChanged: (bool value) {
                      setState(() {
                        _isNotificationEnabled = value;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              CupertinoButton.filled(
                onPressed: () => _showCupertinoDialog(context),
                child: const Text('Show iOS Dialog'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showMaterialDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Material Dialog'),
          content: const Text(
              'This is a Material Design dialog with Android-style buttons.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('CANCEL'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _showCupertinoDialog(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: const Text('Cupertino Dialog'),
          content:
              const Text('This is a Cupertino dialog with iOS-style buttons.'),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            CupertinoDialogAction(
              onPressed: () => Navigator.of(context).pop(),
              isDefaultAction: true,
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
