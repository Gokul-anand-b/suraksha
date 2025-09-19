import 'package:flutter/material.dart';

class PanicScreen extends StatefulWidget {
  const PanicScreen({super.key});

  @override
  _PanicScreenState createState() => _PanicScreenState();
}

class _PanicScreenState extends State<PanicScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isPressed = false;
  int _pressCount = 0;
  
  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _animation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
    
    _controller.repeat(reverse: true);
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  
  void _triggerSOS(BuildContext context) {
    setState(() {
      _isPressed = true;
      _pressCount++;
    });
    
    // Show confirmation dialog after 3 presses
    if (_pressCount >= 3) {
      _showConfirmationDialog(context);
      _pressCount = 0;
    }
    
    // Reset after 2 seconds
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isPressed = false;
        });
      }
    });
  }
  
  void _showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Emergency Alert", style: TextStyle(color: Colors.red)),
          content: Text("Are you sure you want to send an emergency alert to authorities and your emergency contacts?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _sendEmergencyAlert(context);
              },
              child: Text("Send Alert", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
  
  void _sendEmergencyAlert(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.warning, color: Colors.white),
            SizedBox(width: 10),
            Expanded(
              child: Text("SOS Alert Sent! Authorities and emergency contacts notified 🚨"),
            ),
          ],
        ),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 5),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: "OK",
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
    
    // Haptic feedback
    // Uncomment if you have haptic feedback package
    // HapticFeedback.heavyImpact();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.deepPurple.shade800,
              Colors.red.shade700,
              Colors.deepPurple.shade900,
            ],
          ),
        ),
        child: Column(
          children: [
            // App Bar
            AppBar(
              title: Text("Emergency Assistance"),
              backgroundColor: Colors.transparent,
              elevation: 0,
              actions: [
                IconButton(
                  icon: Icon(Icons.settings, color: Colors.white),
                  onPressed: () {
                    // Emergency settings
                  },
                ),
              ],
            ),
            
            // Instructions
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: Column(
                children: [
                  Icon(Icons.emergency, size: 40, color: Colors.white),
                  SizedBox(height: 16),
                  Text(
                    "Emergency Button",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Press and hold the button for 3 seconds to send an emergency alert to authorities and your emergency contacts",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            
            // Emergency Button
            Expanded(
              child: Center(
                child: GestureDetector(
                  onLongPress: () => _triggerSOS(context),
                  child: ScaleTransition(
                    scale: _animation,
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      width: _isPressed ? 220 : 200,
                      height: _isPressed ? 220 : 200,
                      decoration: BoxDecoration(
                        color: _isPressed ? Colors.red.shade900 : Colors.red,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.withOpacity(0.5),
                            blurRadius: _isPressed ? 30 : 20,
                            spreadRadius: _isPressed ? 10 : 5,
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.emergency,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            
            // Emergency Contacts
            Container(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    "Emergency Contacts will receive:",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildContactAction(Icons.location_on, "Your Location"),
                      _buildContactAction(Icons.record_voice_over, "Audio Recording"),
                      _buildContactAction(Icons.camera_alt, "Photos"),
                    ],
                  ),
                ],
              ),
            ),
            
            // Quick Actions
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildQuickAction(Icons.local_police, "Police", Colors.blue),
                  _buildQuickAction(Icons.local_hospital, "Ambulance", Colors.green),
                  _buildQuickAction(Icons.people, "Emergency Contacts", Colors.orange),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildContactAction(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, size: 24, color: Colors.white),
        SizedBox(height: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
  
  Widget _buildQuickAction(IconData icon, String text, Color color) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: color,
          radius: 28,
          child: Icon(icon, color: Colors.white, size: 24),
        ),
        SizedBox(height: 8),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}