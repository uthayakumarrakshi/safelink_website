import 'package:first_app/services/iot_service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class AlertButton extends StatefulWidget {
  final String buttonText;
  final IconData? icon;
  final Color? color;
  final VoidCallback? onAlertSent; // Callback when alert is sent
  
  const AlertButton({
    super.key,
    this.buttonText = 'SOS EMERGENCY',
    this.icon = Icons.warning_amber_rounded,
    this.color = Colors.red,
    this.onAlertSent,
  });

  @override
  State<AlertButton> createState() => _AlertButtonState();
}

class _AlertButtonState extends State<AlertButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool isSending = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _sendAlert() async {
    // Show confirmation dialog
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Icon(Icons.warning, color: Colors.red, size: 50),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Send Emergency Alert?',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text('This will notify your emergency contacts and trigger the IoT device.'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('CANCEL'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('SEND ALERT'),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    setState(() => isSending = true);

    try {
      // Get settings from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      String esp32Ip = prefs.getString('esp32_ip') ?? '';
      String botToken = prefs.getString('telegram_bot_token') ?? '7724368964:AAEOAOxhVFkVGuNej8RtLkwZs4waZhGSMwk';
      String chatId = prefs.getString('telegram_chat_id') ?? '5600619450';

      // Get location (skip on web)
      Map<String, double>? location;
      if (!kIsWeb) {
        location = await IoTService.getCurrentLocation();
      }

      bool alertSent = false;

      // Send to ESP32 if IP is configured
      if (esp32Ip.isNotEmpty) {
        bool esp32Sent = await IoTService.sendAlertToESP32(
          esp32Ip: esp32Ip,
          location: location,
        );
        if (esp32Sent) alertSent = true;
      }

      // Send Telegram alert
      bool telegramSent = await IoTService.sendTelegramAlert(
        botToken: botToken,
        chatId: chatId,
        location: location,
      );
      if (telegramSent) alertSent = true;

      if (alertSent) {
        _showSuccessDialog(location);
        if (widget.onAlertSent != null) {
          widget.onAlertSent!(); // Trigger callback
        }
      } else {
        Fluttertoast.showToast(
          msg: "Failed to send alerts. Check settings.",
          backgroundColor: Colors.red,
        );
      }
    } catch (e) {
      print("Error: $e");
      Fluttertoast.showToast(
        msg: "Error sending alert",
        backgroundColor: Colors.red,
      );
    } finally {
      setState(() => isSending = false);
    }
  }

  void _showSuccessDialog(Map<String, double>? location) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Icon(Icons.check_circle, color: Colors.green, size: 50),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Alert Sent!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text('Emergency alert has been sent successfully.'),
              if (location != null) ...[
                const SizedBox(height: 10),
                Text('📍 ${location['latitude']?.toStringAsFixed(4)}, ${location['longitude']?.toStringAsFixed(4)}'),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      onTap: isSending ? null : _sendAlert,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: double.infinity,
          height: 60,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                widget.color ?? Colors.red,
                (widget.color ?? Colors.red).withOpacity(0.7),
              ],
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: (widget.color ?? Colors.red).withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Center(
            child: isSending
                ? const SizedBox(
                    width: 25,
                    height: 25,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(widget.icon, color: Colors.white, size: 24),
                      const SizedBox(width: 8),
                      Text(
                        widget.buttonText,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}