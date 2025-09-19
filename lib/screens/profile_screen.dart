import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
              title: Text("My Profile"),
              backgroundColor: Colors.transparent,
              elevation: 0,
              actions: [
                IconButton(
                  icon: Icon(Icons.edit, color: Colors.white),
                  onPressed: () {
                    // Edit profile functionality
                  },
                ),
              ],
            ),
            
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Profile Header
                    Container(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          // Profile Avatar
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.2),
                            ),
                            child: CircleAvatar(
                              radius: 50,
                              backgroundColor: Colors.deepPurple.shade300,
                              child: Icon(Icons.person, size: 60, color: Colors.white),
                            ),
                          ),
                          
                          SizedBox(height: 20),
                          
                          // User Name
                          Text(
                            "John Doe",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          
                          SizedBox(height: 5),
                          
                          // User Email
                          Text(
                            "johndoe@email.com",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                          
                          SizedBox(height: 15),
                          
                          // Status Badge
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.green),
                            ),
                            child: Text(
                              "Verified Account",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Profile Content
                    Container(
                      padding: EdgeInsets.only(top: 24, left: 16, right: 16, bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                      ),
                      child: Column(
                        children: [
                          // Personal Information Section
                          _buildSectionHeader("Personal Information"),
                          
                          _buildInfoCard(
                            icon: Icons.phone,
                            title: "Phone Number",
                            value: "+91 9876543210",
                          ),
                          
                          _buildInfoCard(
                            icon: Icons.badge,
                            title: "Tourist ID",
                            value: "TID12345",
                          ),
                          
                          _buildInfoCard(
                            icon: Icons.location_on,
                            title: "Current Location",
                            value: "New Delhi, India",
                          ),
                          
                          SizedBox(height: 24),
                          
                          // Emergency Contacts Section
                          _buildSectionHeader("Emergency Contacts"),
                          
                          _buildEmergencyContact(
                            name: "Emergency Contact 1",
                            number: "+91 9123456789",
                            relation: "Family",
                          ),
                          
                          _buildEmergencyContact(
                            name: "Emergency Contact 2",
                            number: "+91 9988776655",
                            relation: "Friend",
                          ),
                          
                          SizedBox(height: 24),
                          
                          // App Settings Section
                          _buildSectionHeader("App Settings"),
                          
                          _buildSettingsOption(
                            icon: Icons.notifications,
                            title: "Notifications",
                            value: true,
                            onChanged: (value) {},
                          ),
                          
                          _buildSettingsOption(
                            icon: Icons.location_on,
                            title: "Location Services",
                            value: true,
                            onChanged: (value) {},
                          ),
                          
                          _buildSettingsOption(
                            icon: Icons.security,
                            title: "Privacy Mode",
                            value: false,
                            onChanged: (value) {},
                          ),
                          
                          SizedBox(height: 24),
                          
                          // Support Section
                          _buildSectionHeader("Support"),
                          
                          _buildSupportOption(
                            icon: Icons.help,
                            title: "Help & Support",
                            onTap: () {},
                          ),
                          
                          _buildSupportOption(
                            icon: Icons.description,
                            title: "Terms & Conditions",
                            onTap: () {},
                          ),
                          
                          _buildSupportOption(
                            icon: Icons.privacy_tip,
                            title: "Privacy Policy",
                            onTap: () {},
                          ),
                          
                          SizedBox(height: 30),
                          
                          // Logout Button
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepPurple,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 2,
                              ),
                              onPressed: () {
                                _showLogoutConfirmation(context);
                              },
                              child: Text(
                                "Logout",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          
                          SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16),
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
  
  Widget _buildInfoCard({required IconData icon, required String title, required String value}) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildEmergencyContact({required String name, required String number, required String relation}) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.red.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.emergency, color: Colors.red),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  number,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  relation,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.phone, color: Colors.deepPurple),
            onPressed: () {
              // Call emergency contact
            },
          ),
        ],
      ),
    );
  }
  
  Widget _buildSettingsOption({required IconData icon, required String title, required bool value, required Function(bool) onChanged}) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple),
          SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.deepPurple,
          ),
        ],
      ),
    );
  }
  
  Widget _buildSupportOption({required IconData icon, required String title, required Function() onTap}) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap,
        contentPadding: EdgeInsets.zero,
      ),
    );
  }
  
  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Logout", style: TextStyle(color: Colors.deepPurple)),
          content: Text("Are you sure you want to logout from Suraksha?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushReplacementNamed(context, '/login');
              },
              child: Text("Logout", style: TextStyle(color: Colors.deepPurple)),
            ),
          ],
        );
      },
    );
  }
}