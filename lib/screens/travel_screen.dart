import 'package:flutter/material.dart';

class TravelScreen extends StatefulWidget {
  const TravelScreen({super.key});

  @override
  _TravelScreenState createState() => _TravelScreenState();
}

class _TravelScreenState extends State<TravelScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Map<String, dynamic>> _upcomingTrips = [
    {
      'destination': 'Goa Beach Resort',
      'date': 'Dec 15 - Dec 20, 2023',
      'status': 'Confirmed',
      'color': Colors.blue,
      'icon': Icons.beach_access,
    },
    {
      'destination': 'Himalayan Trek',
      'date': 'Jan 5 - Jan 12, 2024',
      'status': 'Planning',
      'color': Colors.green,
      'icon': Icons.landscape,
    },
  ];

  final List<Map<String, dynamic>> _travelTips = [
    {
      'title': 'Emergency Numbers',
      'icon': Icons.emergency,
      'color': Colors.red,
      'items': ['Local Police: 100', 'Ambulance: 102', 'Tourist Helpline: 1363']
    },
    {
      'title': 'Health Precautions',
      'icon': Icons.medical_services,
      'color': Colors.green,
      'items': ['Carry prescribed medications', 'Drink bottled water', 'Use mosquito repellent']
    },
    {
      'title': 'Document Safety',
      'icon': Icons.description,
      'color': Colors.blue,
      'items': ['Keep digital copies', 'Use hotel safe', 'Carry photocopies']
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

@override
Widget build(BuildContext context) {
  return Scaffold(
    extendBodyBehindAppBar: true,
    appBar: AppBar(
      title: Text("Travel Planner"),
      backgroundColor: Colors.transparent,
      elevation: 0,
      actions: [
        IconButton(
          icon: Icon(Icons.add, color: Colors.white),
          onPressed: () {
            // Add new trip
          },
        ),
      ],
      bottom: TabBar(
        controller: _tabController,
        indicatorColor: Colors.white,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white70,
        tabs: [
          Tab(text: "My Trips"),
          Tab(text: "Safety Tips"),
          Tab(text: "Essentials"),
        ],
      ),
    ),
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
      child: TabBarView(
        controller: _tabController,
        children: [
          _buildTripsTab(),
          _buildSafetyTipsTab(),
          _buildEssentialsTab(),
        ],
      ),
    ),
  );
}

  
  Widget _buildTripsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Upcoming Trips",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          SizedBox(height: 16),
          
          // Upcoming Trips List
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: _upcomingTrips.length,
            itemBuilder: (context, index) {
              return _buildTripCard(_upcomingTrips[index]);
            },
          ),
          
          SizedBox(height: 24),
          
          Text(
            "Recent Trips",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          SizedBox(height: 16),
          
          // Recent Trips (Empty State)
          Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Icon(Icons.card_travel, size: 50, color: Colors.grey.shade400),
                SizedBox(height: 16),
                Text(
                  "No recent trips",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Your past travels will appear here",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildTripCard(Map<String, dynamic> trip) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: trip['color'].withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(trip['icon'], color: trip['color']),
        ),
        title: Text(
          trip['destination'],
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4),
            Text(trip['date']),
            SizedBox(height: 4),
            Chip(
              label: Text(
                trip['status'],
                style: TextStyle(fontSize: 12, color: Colors.white),
              ),
              backgroundColor: trip['color'],
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ],
        ),
        trailing: Icon(Icons.chevron_right),
        onTap: () {
          // Navigate to trip details
        },
      ),
    );
  }
  
  Widget _buildSafetyTipsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Travel Safety Guide",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Essential tips to stay safe during your travels",
            style: TextStyle(color: Colors.grey.shade600),
          ),
          SizedBox(height: 24),
          
          // Safety Tips List
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: _travelTips.length,
            itemBuilder: (context, index) {
              return _buildSafetyTipCard(_travelTips[index]);
            },
          ),
          
          SizedBox(height: 24),
          
          // Emergency Preparedness
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.red.shade100),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.warning, color: Colors.red),
                    SizedBox(width: 8),
                    Text(
                      "Emergency Preparedness",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red.shade700,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  "• Save local emergency numbers in your phone\n• Share your itinerary with trusted contacts\n• Know the location of your country's embassy\n• Keep emergency cash separate from your wallet",
                  style: TextStyle(
                    height: 1.5,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildSafetyTipCard(Map<String, dynamic> tip) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ExpansionTile(
        leading: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: tip['color'].withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(tip['icon'], color: tip['color']),
        ),
        title: Text(
          tip['title'],
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(24, 0, 24, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...tip['items'].map<Widget>((item) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("• ", style: TextStyle(fontWeight: FontWeight.bold)),
                        Expanded(child: Text(item)),
                      ],
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildEssentialsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Travel Essentials",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Checklist for your next adventure",
            style: TextStyle(color: Colors.grey.shade600),
          ),
          SizedBox(height: 24),
          
          // Essentials Checklist
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Packing Checklist",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  SizedBox(height: 16),
                  _buildChecklistItem("Passport & Travel Documents", true),
                  _buildChecklistItem("Travel Insurance", true),
                  _buildChecklistItem("Prescription Medications", false),
                  _buildChecklistItem("Emergency Contact Info", false),
                  _buildChecklistItem("Power Adapter & Chargers", false),
                  _buildChecklistItem("First Aid Kit", false),
                  _buildChecklistItem("Copies of Important Documents", false),
                ],
              ),
            ),
          ),
          
          SizedBox(height: 24),
          
          // Travel Resources
          Text(
            "Travel Resources",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          SizedBox(height: 16),
          
          GridView.count(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
            children: [
              _buildResourceCard(Icons.language, "Travel Advisories", Colors.blue),
              _buildResourceCard(Icons.local_hospital, "Medical Info", Colors.green),
              _buildResourceCard(Icons.attach_money, "Currency", Colors.orange),
              _buildResourceCard(Icons.translate, "Language Guide", Colors.purple),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildChecklistItem(String text, bool checked) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Checkbox(
            value: checked,
            onChanged: (value) {
              // Handle checkbox change
            },
            activeColor: Colors.deepPurple,
          ),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
  
  Widget _buildResourceCard(IconData icon, String title, Color color) {
    return Card(
      color: color.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // Navigate to resource
        },
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 30, color: color),
              SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}