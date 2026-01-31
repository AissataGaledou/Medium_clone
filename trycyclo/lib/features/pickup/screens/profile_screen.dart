import 'package:flutter/material.dart';
import 'requests_screen.dart';
import 'update_profile_screen.dart';
import '../../profile/screens/privacy_and_security_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _darkMode = false;
  String _userName = 'Kamal Idris';
  String _userEmail = '';
  String _userPhone = '';
  String _userAddress = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F5),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Column(
        children: [
          // Profile header section
          _buildProfileHeader(),
          const SizedBox(height: 30),
          
          // Settings list
          Expanded(
            child: _buildSettingsList(),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        const SizedBox(height: 20),
        
        // Profile avatar with camera overlay
        Stack(
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/profile_avatar.jpg', // User can replace this image
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Icon(
                        Icons.person,
                        size: 60,
                        color: Colors.white,
                      ),
                    );
                  },
                ),
              ),
            ),
            
            // Camera icon overlay
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF244800),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(
                  Icons.camera_alt,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 16),
        
        // Profile name
        const Text(
          'Kamal Idris',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildSettingsList() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      children: [
        _buildSettingsSection([
          _buildSettingItem(
            icon: Icons.person,
            title: 'Update Profile Info',
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UpdateProfileScreen(
                    currentName: _userName,
                    currentEmail: _userEmail,
                    currentPhone: _userPhone,
                    currentAddress: _userAddress,
                  ),
                ),
              );
              
              // Update profile if data was returned
              if (result != null && result is Map<String, String>) {
                setState(() {
                  _userName = result['name'] ?? _userName;
                  _userEmail = result['email'] ?? _userEmail;
                  _userPhone = result['phone'] ?? _userPhone;
                  _userAddress = result['address'] ?? _userAddress;
                });
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Profile updated successfully!'),
                    backgroundColor: Color(0xFF244800),
                  ),
                );
              }
            },
          ),
          _buildSettingItem(
            icon: Icons.credit_card,
            title: 'Payment',
            onTap: () {
              // Navigate to payment settings
            },
          ),
        ]),
        
        const SizedBox(height: 20),
        
        _buildSettingsSection([
          _buildSettingItem(
            icon: Icons.dark_mode,
            title: 'Dark Mode',
            onTap: () {
              setState(() {
                _darkMode = !_darkMode;
              });
            },
            showToggle: true,
            toggleValue: _darkMode,
          ),
          _buildSettingItem(
            icon: Icons.photo_camera,
            title: 'My Media',
            onTap: () {
              // Navigate to media gallery
            },
          ),
        ]),
        
        const SizedBox(height: 20),
        
        _buildSettingsSection([
          _buildSettingItem(
            icon: Icons.security,
            title: 'Privacy & Security',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PrivacyAndSecurityScreen(),
                ),
              );
            },
          ),
          _buildHighlightedSettingItem(
            icon: Icons.star,
            title: 'Earn as a Rider',
            onTap: () {
              // Navigate to rider registration
            },
          ),
        ]),
      ],
    );
  }

  Widget _buildSettingsSection(List<Widget> items) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: items,
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool showToggle = false,
    bool toggleValue = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 5,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Icon(
                icon,
                color: const Color(0xFF244800),
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (showToggle) ...[
              Switch(
                value: toggleValue,
                onChanged: (value) {
                  setState(() {
                    _darkMode = value;
                  });
                },
                activeColor: const Color(0xFF244800),
              ),
            ] else ...[
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey,
                size: 16,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHighlightedSettingItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF244800),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: const Color(0xFFFFA726), // Orange/yellow color
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 16,
            ),
          ],
        ),
      ),
    );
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
        currentIndex: 2, // Profile tab selected
        onTap: (index) {
          if (index == 0) {
            Navigator.of(context).popUntil((route) => route.isFirst);
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const RequestsScreen(),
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
            icon: Icon(Icons.list, color: Colors.grey),
            label: 'Requests',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: Color(0xFF244800)),
            label: 'Profile',
          ),
        ],
        selectedItemColor: const Color(0xFF244800),
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}
