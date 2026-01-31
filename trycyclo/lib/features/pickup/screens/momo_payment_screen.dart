import 'package:flutter/material.dart';
import 'receipt_screen.dart';
import 'rate_rider_screen.dart';
import '../models/rider.dart';

class MomoPaymentScreen extends StatefulWidget {
  final double amount;
  final String pickupId;

  const MomoPaymentScreen({
    super.key,
    required this.amount,
    required this.pickupId,
  });

  @override
  State<MomoPaymentScreen> createState() => _MomoPaymentScreenState();
}

class _MomoPaymentScreenState extends State<MomoPaymentScreen> {
  String? _selectedNetwork;
  String _selectedCountry = 'GH'; // Default to Ghana
  final TextEditingController _phoneController = TextEditingController();

  final List<Map<String, dynamic>> _networkProviders = [
    {
      'name': 'MTN',
      'color': Colors.yellow[700],
      'logo': 'asset/images/mtn_logo.png', // Fixed to match pubspec.yaml path
    },
    {
      'name': 'Vodafone',
      'color': Colors.red[700],
      'logo': null, // Set to null since logo doesn't exist yet
    },
    {
      'name': 'AirtelTigo',
      'color': Colors.blue[700],
      'logo': null, // Set to null since logo doesn't exist yet
    },
  ];

  final List<Map<String, dynamic>> _countries = [
    {'code': 'GH', 'name': 'Ghana', 'flag': '🇬🇭', 'dialCode': '+233'},
    {'code': 'NG', 'name': 'Nigeria', 'flag': '🇳🇬', 'dialCode': '+234'},
    {'code': 'KE', 'name': 'Kenya', 'flag': '🇰🇪', 'dialCode': '+254'},
    {'code': 'ZA', 'name': 'South Africa', 'flag': '🇿🇦', 'dialCode': '+27'},
    {'code': 'US', 'name': 'United States', 'flag': '🇺🇸', 'dialCode': '+1'},
    {'code': 'UK', 'name': 'United Kingdom', 'flag': '🇬🇧', 'dialCode': '+44'},
  ];

  @override
  void initState() {
    super.initState();
    _selectedNetwork = 'MTN';
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            const Text(
              'Pay with Momo',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Fill your account details to make payment through momo',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              
              // Select Network Provider
              const Text(
                'Select Network Provider',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              _buildNetworkProviderSection(),
              const SizedBox(height: 20),
              
              // Enter Phone Number
              const Text(
                'Enter Phone number',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              _buildPhoneNumberSection(),
              
              const Spacer(),
              
              // Pay Button
              _buildPayButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNetworkProviderSection() {
    return Container(
      width: double.infinity, // Match phone input field width
      height: 50, // Fixed height
      decoration: BoxDecoration(
        color: const Color(0xFFACD69D), // Updated to #ACD69D
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green[200]!),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedNetwork,
          isExpanded: true,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          items: _networkProviders.map((provider) {
            return DropdownMenuItem<String>(
              value: provider['name'],
              child: Row(
                children: [
                  // Use actual logo if available, otherwise fallback to colored circle
                  if (provider['logo'] != null)
                    Image.asset(
                      provider['logo'],
                      width: 32,
                      height: 32,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback to colored circle if logo fails to load
                        return Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: provider['color'],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              provider['name'][0],
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        );
                      },
                    )
                  else
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: provider['color'],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          provider['name'][0],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(width: 12),
                  Text(
                    provider['name'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  // Removed the duplicate arrow since Flutter DropdownButton already has one
                ],
              ),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedNetwork = value;
            });
          },
        ),
      ),
    );
  }

  Widget _buildPhoneNumberSection() {
    final selectedCountry = _countries.firstWhere((country) => country['code'] == _selectedCountry);
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: TextField(
        controller: _phoneController,
        keyboardType: TextInputType.phone,
        decoration: InputDecoration(
          prefixIcon: GestureDetector(
            onTap: () => _showCountrySelector(),
            child: Container(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    selectedCountry['flag'],
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.keyboard_arrow_down, color: Colors.grey, size: 16),
                ],
              ),
            ),
          ),
          hintText: '${selectedCountry['dialCode']} 20 123 1234', // Updated placeholder
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  void _showCountrySelector() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Allow scrolling
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.6, // Limit height to 60% of screen
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Country',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            // Make the country list scrollable
            Expanded(
              child: ListView(
                shrinkWrap: true,
                children: _countries.map((country) => ListTile(
                  leading: Text(
                    country['flag'],
                    style: const TextStyle(fontSize: 24),
                  ),
                  title: Text(country['name']),
                  subtitle: Text(country['dialCode']),
                  trailing: _selectedCountry == country['code']
                      ? const Icon(Icons.check, color: Colors.green)
                      : null,
                  onTap: () {
                    setState(() {
                      _selectedCountry = country['code'];
                    });
                    Navigator.pop(context);
                  },
                )).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPayButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          _processPayment();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF284800), // Updated to #284800
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Text(
          'Pay ₵${widget.amount.toStringAsFixed(2)}',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _processPayment() {
    if (_selectedNetwork == null || _phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(),
            SizedBox(width: 20),
            Text('Processing payment...'),
          ],
        ),
      ),
    );

    // Simulate payment processing
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pop(); // Close loading dialog
      
      // Show rating screen as modal bottom sheet with onClosing callback
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        enableDrag: true,
        builder: (context) => RateRiderScreen(
          rider: const Rider(
            id: '1',
            name: 'Idris Kamal',
            rating: 4.8,
            vehicleType: 'Truck',
            vehicleNumber: '12 pickups',
          ),
        ),
      ).then((_) {
        // When modal is closed (swipe down, tap outside, etc.), navigate to receipt
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const ReceiptScreen(),
          ),
        );
      });
    });
  }
}