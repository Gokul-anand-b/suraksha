import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _locationEnabled = true;
  bool _privacyMode = false;
  bool _emergencyAutoDial = true;
  bool _vibrationAlerts = true;
  bool _soundAlerts = true;
  
  String _language = 'English';
  String _theme = 'System Default';
  String _distanceUnit = 'Kilometers';

  final List<String> _languages = ['English', 'Hindi', 'Spanish', 'French', 'German'];
  final List<String> _themes = ['System Default', 'Light', 'Dark'];
  final List<String> _distanceUnits = ['Kilometers', 'Miles'];

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Select Language"),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _languages.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  title: Text(_languages[index]),
                  trailing: _language == _languages[index] 
                      ? Icon(Icons.check, color: Colors.deepPurple) 
                      : null,
                  onTap: () {
                    setState(() {
                      _language = _languages[index];
                    });
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _showThemeDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Select Theme"),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _themes.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  title: Text(_themes[index]),
                  trailing: _theme == _themes[index] 
                      ? Icon(Icons.check, color: Colors.deepPurple) 
                      : null,
                  onTap: () {
                    setState(() {
                      _theme = _themes[index];
                    });
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _showDistanceUnitDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Select Distance Unit"),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _distanceUnits.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  title: Text(_distanceUnits[index]),
                  trailing: _distanceUnit == _distanceUnits[index] 
                      ? Icon(Icons.check, color: Colors.deepPurple) 
                      : null,
                  onTap: () {
                    setState(() {
                      _distanceUnit = _distanceUnits[index];
                    });
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
        );
      },
    );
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
              Colors.deepPurple.shade700,
              Colors.purple.shade500,
              Colors.deepPurple.shade800,
            ],
          ),
        ),
        child: Column(
          children: [
            // App Bar
            AppBar(
              title: Text("Settings"),
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),
            
            Expanded(
              child: Container(
                padding: EdgeInsets.only(top: 24, left: 16, right: 16, bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Account Settings
                      _buildSectionHeader("Account Settings"),
                      _buildSettingsCard(
                        children: [
                          _buildSettingsItem(
                            icon: Icons.person,
                            title: "Edit Profile",
                            onTap: () {
                              // Navigate to edit profile
                            },
                          ),
                          _buildSettingsItem(
                            icon: Icons.emergency,
                            title: "Emergency Contacts",
                            onTap: () {
                              // Navigate to emergency contacts
                            },
                          ),
                          _buildSettingsItem(
                            icon: Icons.security,
                            title: "Privacy & Security",
                            onTap: () {
                              // Navigate to privacy settings
                            },
                          ),
                        ],
                      ),
                      
                      SizedBox(height: 24),
                      
                      // App Preferences
                      _buildSectionHeader("App Preferences"),
                      _buildSettingsCard(
                        children: [
                          _buildSettingsItemWithValue(
                            icon: Icons.language,
                            title: "Language",
                            value: _language,
                            onTap: _showLanguageDialog,
                          ),
                          _buildSettingsItemWithValue(
                            icon: Icons.brightness_6,
                            title: "Theme",
                            value: _theme,
                            onTap: _showThemeDialog,
                          ),
                          _buildSettingsItemWithValue(
                            icon: Icons.straighten,
                            title: "Distance Unit",
                            value: _distanceUnit,
                            onTap: _showDistanceUnitDialog,
                          ),
                        ],
                      ),
                      
                      SizedBox(height: 24),
                      
                      // Notification Settings
                      _buildSectionHeader("Notifications"),
                      _buildSettingsCard(
                        children: [
                          _buildToggleSettingsItem(
                            icon: Icons.notifications,
                            title: "Enable Notifications",
                            value: _notificationsEnabled,
                            onChanged: (value) {
                              setState(() {
                                _notificationsEnabled = value;
                              });
                            },
                          ),
                          _buildToggleSettingsItem(
                            icon: Icons.vibration,
                            title: "Vibration Alerts",
                            value: _vibrationAlerts,
                            onChanged: (value) {
                              setState(() {
                                _vibrationAlerts = value;
                              });
                            },
                          ),
                          _buildToggleSettingsItem(
                            icon: Icons.volume_up,
                            title: "Sound Alerts",
                            value: _soundAlerts,
                            onChanged: (value) {
                              setState(() {
                                _soundAlerts = value;
                              });
                            },
                          ),
                        ],
                      ),
                      
                      SizedBox(height: 24),
                      
                      // Safety & Security
                      _buildSectionHeader("Safety & Security"),
                      _buildSettingsCard(
                        children: [
                          _buildToggleSettingsItem(
                            icon: Icons.location_on,
                            title: "Location Services",
                            value: _locationEnabled,
                            onChanged: (value) {
                              setState(() {
                                _locationEnabled = value;
                              });
                            },
                          ),
                          _buildToggleSettingsItem(
                            icon: Icons.visibility_off,
                            title: "Privacy Mode",
                            value: _privacyMode,
                            onChanged: (value) {
                              setState(() {
                                _privacyMode = value;
                              });
                            },
                          ),
                          _buildToggleSettingsItem(
                            icon: Icons.emergency,
                            title: "Auto Emergency Dial",
                            value: _emergencyAutoDial,
                            onChanged: (value) {
                              setState(() {
                                _emergencyAutoDial = value;
                              });
                            },
                          ),
                        ],
                      ),
                      
                      SizedBox(height: 24),
                      
                      // Support & About
                      _buildSectionHeader("Support & About"),
                      _buildSettingsCard(
                        children: [
                          _buildSettingsItem(
                            icon: Icons.help,
                            title: "Help & Support",
                            onTap: () {
                              // Navigate to help
                            },
                          ),
                          _buildSettingsItem(
                            icon: Icons.description,
                            title: "Terms of Service",
                            onTap: () {
                              // Navigate to terms
                            },
                          ),
                          _buildSettingsItem(
                            icon: Icons.privacy_tip,
                            title: "Privacy Policy",
                            onTap: () {
                              // Navigate to privacy policy
                            },
                          ),
                          _buildSettingsItem(
                            icon: Icons.info,
                            title: "About Suraksha",
                            onTap: () {
                              // Navigate to about
                            },
                          ),
                        ],
                      ),
                      
                      SizedBox(height: 30),
                      
                      // App Version
                      Center(
                        child: Text(
                          "Suraksha App v1.2.0",
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12, left: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.deepPurple,
        ),
      ),
    );
  }
  
  Widget _buildSettingsCard({required List<Widget> children}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: children,
        ),
      ),
    );
  }
  
  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    required Function() onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title),
      trailing: Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }
  
  Widget _buildSettingsItemWithValue({
    required IconData icon,
    required String title,
    required String value,
    required Function() onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(color: Colors.grey.shade600),
          ),
          SizedBox(width: 8),
          Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
      onTap: onTap,
    );
  }
  
  Widget _buildToggleSettingsItem({
    required IconData icon,
    required String title,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.deepPurple,
      ),
    );
  }
}