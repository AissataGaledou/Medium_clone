import 'package:flutter/material.dart';
import 'profile_screen.dart';

enum RequestStatus { upcoming, successful, cancelled }

class RequestsScreen extends StatefulWidget {
  const RequestsScreen({super.key});

  @override
  State<RequestsScreen> createState() => _RequestsScreenState();
}

class _RequestsScreenState extends State<RequestsScreen> {
  RequestStatus _selectedTab = RequestStatus.upcoming;
  final TextEditingController _searchController = TextEditingController();
  late List<Map<String, dynamic>> _requests;

  @override
  void initState() {
    super.initState();
    _requests = _getRequestsForTab();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFFF5F5F5),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Requests',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Column(
        children: [
          // Tabs
          _buildTabs(),
          const SizedBox(height: 16),
          
          // Search bar
          _buildSearchBar(),
          const SizedBox(height: 20),
          
          // Request list
          Expanded(
            child: _buildRequestList(),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildTabs() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildTab('Upcoming', RequestStatus.upcoming),
          _buildTab('Successful', RequestStatus.successful),
          _buildTab('Cancelled', RequestStatus.cancelled),
        ],
      ),
    );
  }

  Widget _buildTab(String text, RequestStatus status) {
    bool isSelected = _selectedTab == status;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTab = status;
        });
      },
      child: Column(
        children: [
          Text(
            text,
            style: TextStyle(
              color: isSelected ? const Color(0xFF284800) : Colors.grey,  // Green when selected, grey when not
              fontSize: 16,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.none,  // No text underline
            ),
          ),
          Container(
            height: 2,
            width: text.length * 8.0,
            color: isSelected ? const Color(0xFF284800) : Colors.transparent,  // Green underline only for selected
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'Looking for a booking...?',
                hintStyle: TextStyle(color: Colors.grey),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          const Icon(Icons.filter_list, color: Colors.grey, size: 20),
        ],
      ),
    );
  }

  Widget _buildRequestList() {
    List<Map<String, dynamic>> requests = _getRequestsForTab();
    
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: requests.length,
      itemBuilder: (context, index) {
        final request = requests[index];
        return _buildRequestCard(request, index);
      },
    );
  }

  Widget _buildRequestCard(Map<String, dynamic> request, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date and time
          Text(
            request['dateTime'],
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          
          // Rider info and remind toggle (only for upcoming)
          Row(
            children: [
              // Rider profile
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Color(0xFFE0E0E0),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 25),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request['riderName'],
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          request['rating'],
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          request['reviews'],
                          style: TextStyle(
                            color: Color(0xFF757575),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Colors.green, size: 14),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            request['location'],
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              
              // Remind toggle - only for upcoming requests
              if (request['status'] == 'upcoming') ...[
                Column(
                  children: [
                    const Text(
                      'Remind Me',
                      style: TextStyle(
                        color: Color(0xFF757575),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Switch(
                      value: _requests[index]['remindMe'],
                      onChanged: (value) {
                        setState(() {
                          _requests[index]['remindMe'] = value;
                        });
                      },
                      activeColor: const Color(0xFF284800),
                    ),
                  ],
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),
          
          // Status buttons
          if (request['status'] == 'upcoming') ...[
            // Upcoming: Cancel and View Details buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Cancel functionality
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF284800),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // View details functionality
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF284800),
                      side: const BorderSide(color: Color(0xFF284800)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('View Details'),
                  ),
                ),
              ],
            ),
          ] else if (request['status'] == 'successful' || request['status'] == 'cancelled') ...[
            // Successful/Cancelled: Only View Details button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // View details functionality
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF284800),
                  side: const BorderSide(color: Color(0xFF284800)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('View Details'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getRequestsForTab() {
    switch (_selectedTab) {
      case RequestStatus.upcoming:
        return [
          {
            'dateTime': '16th December, 2025 1:30pm',
            'riderName': 'Isah Jorah',
            'rating': '4.8',
            'reviews': '(140 Reviews)',
            'location': 'Near Accra Mall',
            'remindMe': true,
            'status': 'upcoming',
          },
          {
            'dateTime': '18th December, 2025 2:00pm',
            'riderName': 'Kwame Asante',
            'rating': '4.6',
            'reviews': '(89 Reviews)',
            'location': 'Osu, Accra',
            'remindMe': false,
            'status': 'upcoming',
          },
          {
            'dateTime': '20th December, 2025 10:00am',
            'riderName': 'Ama Serwaa',
            'rating': '4.9',
            'reviews': '(201 Reviews)',
            'location': 'Labone, Accra',
            'remindMe': true,
            'status': 'upcoming',
          },
        ];
      case RequestStatus.successful:
        return [
          {
            'dateTime': '14th November, 2025 3:45pm',
            'riderName': 'Idris Kamal',
            'rating': '4.8',
            'reviews': '(156 Reviews)',
            'location': 'Kaneshie, Accra',
            'remindMe': false,
            'status': 'successful',
          },
          {
            'dateTime': '12th November, 2025 11:00am',
            'riderName': 'Fatima Alhassan',
            'rating': '4.7',
            'reviews': '(92 Reviews)',
            'location': 'East Legon, Accra',
            'remindMe': false,
            'status': 'successful',
          },
        ];
      case RequestStatus.cancelled:
        return [
          {
            'dateTime': '8th November, 2025 1:00pm',
            'riderName': 'Kofi Mensah',
            'rating': '4.5',
            'reviews': '(67 Reviews)',
            'location': 'Tema, Accra',
            'remindMe': false,
            'status': 'cancelled',
          },
          {
            'dateTime': '5th November, 2025 9:30am',
            'riderName': 'Adjoa Baah',
            'rating': '4.9',
            'reviews': '(118 Reviews)',
            'location': 'Madina, Accra',
            'remindMe': false,
            'status': 'cancelled',
          },
        ];
    }
    return [];
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: 1, // Requests tab selected
        onTap: (index) {
          if (index == 0) {
            Navigator.of(context).popUntil((route) => route.isFirst);
          } else if (index == 2) {
            // Navigate to profile page
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const ProfileScreen(),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.grey),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list, color: Color(0xFF284800)),
            label: 'Requests',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: Colors.grey),
            label: 'Profile',
          ),
        ],
        selectedItemColor: const Color(0xFF284800),
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}
