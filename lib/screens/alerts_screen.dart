import 'package:flutter/material.dart';

class AlertsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> alerts = [
    {
      "zone": "Old Fort Area", 
      "level": "High Risk",
      "type": "Crime Alert",
      "time": "2 hours ago",
      "icon": Icons.warning,
      "color": Colors.red,
      "details": "Multiple reports of theft in this area. Stay vigilant."
    },
    {
      "zone": "Night Bazaar Street", 
      "level": "Crowded",
      "type": "Crowd Alert",
      "time": "5 hours ago",
      "icon": Icons.people,
      "color": Colors.orange,
      "details": "Heavy crowds expected. Watch your belongings."
    },
    {
      "zone": "Riverbank Path", 
      "level": "Restricted",
      "type": "Access Alert",
      "time": "1 day ago",
      "icon": Icons.block,
      "color": Colors.purple,
      "details": "Area closed due to maintenance. Use alternative routes."
    },
    {
      "zone": "Market Square", 
      "level": "Moderate Risk",
      "type": "Scam Alert",
      "time": "3 days ago",
      "icon": Icons.money_off,
      "color": Colors.amber,
      "details": "Reports of tourist scams. Be cautious with street vendors."
    },
  ];

 AlertsScreen({super.key});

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
              title: Text("Geo-Fencing Alerts"),
              backgroundColor: Colors.transparent,
              elevation: 0,
              actions: [
                IconButton(
                  icon: Icon(Icons.refresh, color: Colors.white),
                  onPressed: () {
                    // Refresh alerts
                  },
                ),
                IconButton(
                  icon: Icon(Icons.filter_list, color: Colors.white),
                  onPressed: () {
                    // Filter alerts
                  },
                ),
              ],
            ),
            
            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Current Alerts",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Stay informed about areas to avoid",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            
            // Alerts List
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
                child: Column(
                  children: [
                    // Alert Filters
                    SizedBox(
                      height: 50,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildFilterChip("All", true),
                          _buildFilterChip("High Risk", false),
                          _buildFilterChip("Crowded", false),
                          _buildFilterChip("Restricted", false),
                        ],
                      ),
                    ),
                    
                    SizedBox(height: 16),
                    
                    // Alerts List
                    Expanded(
                      child: ListView.builder(
                        itemCount: alerts.length,
                        itemBuilder: (context, index) {
                          return _buildAlertCard(alerts[index], context);
                        },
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
  
  Widget _buildFilterChip(String label, bool selected) {
    return Container(
      margin: EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (bool value) {
          // Filter logic
        },
        selectedColor: Colors.deepPurple,
        checkmarkColor: Colors.white,
        labelStyle: TextStyle(
          color: selected ? Colors.white : Colors.deepPurple,
        ),
      ),
    );
  }
  
  Widget _buildAlertCard(Map<String, dynamic> alert, BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 3,
      child: ExpansionTile(
        leading: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: alert['color'].withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(alert['icon'], color: alert['color']),
        ),
        title: Text(
          alert['zone'],
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4),
            Text(
              alert['type'],
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.access_time, size: 14, color: Colors.grey),
                SizedBox(width: 4),
                Text(
                  alert['time'],
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        trailing: Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: alert['color'].withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: alert['color']),
          ),
          child: Text(
            alert['level'],
            style: TextStyle(
              color: alert['color'],
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Details:",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade700,
                  ),
                ),
                SizedBox(height: 8),
                Text(alert['details']),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OutlinedButton(
                      onPressed: () {
                        // View on map
                      },
                      child: Text("View on Map"),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                      ),
                      onPressed: () {
                        // Avoid area
                      },
                      child: Text("Avoid Area"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}