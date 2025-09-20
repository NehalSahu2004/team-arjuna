import 'package:flutter/material.dart';
import 'complaintPage.dart';
import 'postcomplaintPage.dart';

class Dashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 10,
        backgroundColor: Color(0xFF26FFB3), // Match the top of the gradient
      ),
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFA5D6A7), // light green
                Color(0xFFB3E5FC), // light blue
              ],
            ),
          ),
          child: Column(
            children: [
              // Top logo
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Image.asset(
                  'assets/images/LOGO1.png',
                  width: 200,
                  height: 100,
                  fit: BoxFit.contain,
                ),
              ),
              // Silhouette image
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Image.asset(
                  'assets/images/Dash.png', // You need to add this image
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
              // Main content card
              Transform.translate(
                offset: Offset(0, -30), // Move the card up
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // User profile section
                      Row(
                        children: [
                          Icon(
                            Icons.person_pin,
                            size: 40,
                            color: Colors.green,
                          ),
                          SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Good Morning,',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Welcome Active Citizen',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Text('Here are today\'s actions for you'),
                      SizedBox(height: 20),
                      // Action buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: _buildActionButton(
                              context,
                              icon: Icons.edit_note,
                              label: 'Post a\nComplaint',
                              description: 'Your grievance will be received with priority.',
                              onTap: () {
                                // Add your navigation code here, e.g.,
                                Navigator.push(context, MaterialPageRoute(builder: (context) => ComplaintPage()));
                              },
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: _buildActionButton(
                              context,
                              icon: Icons.track_changes,
                              label: 'Track\nProgress',
                              description: 'Check the current status of your complaint.',
                              onTap: () {
                                print('Track Progress tapped!');
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => ProgressPage()));
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: _buildActionButton(
                              context,
                              icon: Icons.notifications,
                              label: 'Notifications',
                              description: 'Stay connected with official alerts.',
                              onTap: () {
                                print('Notifications tapped!');
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationsPage()));
                              },
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: _buildActionButton(
                              context,
                              icon: Icons.location_on,
                              label: 'My Area\nComplaints',
                              description: 'View and report complaints in your locality.',
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => MyAreaComplaintsPage()));
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // The corrected _buildActionButton method
  Widget _buildActionButton(
      BuildContext context, {
        required IconData icon,
        required String label,
        required String description,
        required VoidCallback onTap, // Add this parameter
      }) {
    return InkWell( // Wrap the container with InkWell
      onTap: onTap, // Assign the onTap callback
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Color(0xFFF0F4F7), // A light grey color
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 30, color: Colors.blue),
            SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text(
              description,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}