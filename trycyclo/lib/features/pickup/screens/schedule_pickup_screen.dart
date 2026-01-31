import 'package:flutter/material.dart';
import 'schedule_confirmation_screen.dart';

class SchedulePickupScreen extends StatefulWidget {
  const SchedulePickupScreen({super.key});

  @override
  State<SchedulePickupScreen> createState() => _SchedulePickupScreenState();
}

class _SchedulePickupScreenState extends State<SchedulePickupScreen> {
  DateTime _selectedDate = DateTime(2025, 11, 13); // November 13, 2025
  String _selectedTime = '1:00pm';
  bool _isRepeatWeekly = true;
  bool _shareLocation = true; // Location sharing state
  int _currentMonth = 11; // November
  int _currentYear = 2025;

  // Available times
  final List<String> _availableTimes = [
    '9:00am', '9:30am', '10:00am', '10:30am',
    '11:00am', '11:30am', '12:00pm', '12:30pm',
    '1:00pm', '1:30pm', '2:00pm', '2:30pm',
    '3:00pm', '3:30pm', '4:00pm', '4:30pm',
    '5:00pm', '5:30pm', '6:00pm'
  ];

  @override
  Widget build(BuildContext context) {
    // Debug print to check selection
    print('Selected date: $_selectedDate');
    print('Current month: $_currentMonth, year: $_currentYear');
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Schedule Pickup',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Subtitle
              const Text(
                'Pick the day and time that works best for us to come get your borla',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 24),
              
              // Location Card
              _buildLocationCard(),
              const SizedBox(height: 20),
              
              // Date Selection Card
              _buildDateSelectionCard(),
              const SizedBox(height: 20),
              
              // Time Selection Card
              _buildTimeSelectionCard(),
              const SizedBox(height: 30),
              
              // Repeat checkbox and Save button
              _buildBottomSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLocationCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F7F7),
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
          const Text(
            'Location',
            style: TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          
          // Detected location
          const Text(
            'Maamobi - Kaneshie Station',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),
          
          // Current location
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Image.asset(
                  'asset/images/ic_Pin.png',
                  width: 24,
                  height: 24,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.location_on, color: Color(0xFF284800), size: 20);
                  },
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Pickup your preferred location',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 16),
              ],
            ),
          ),
          const SizedBox(height: 12),
          
          // Share location
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Image.asset(
                  'asset/images/share_icons.png',
                  width: 20,
                  height: 20,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.share_location, color: Color(0xFF284800), size: 20);
                  },
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Share current location with Rider',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                ),
                Switch(
                  value: _shareLocation,
                  onChanged: (value) {
                    setState(() {
                      _shareLocation = value;
                    });
                  },
                  activeColor: Colors.white,
                  activeTrackColor: const Color(0xFF284800),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateSelectionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F7F7),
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
          const Text(
            'Select Date',
            style: TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          
          // Month navigation
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    if (_currentMonth == 1) {
                      _currentMonth = 12;
                      _currentYear--;
                    } else {
                      _currentMonth--;
                    }
                  });
                },
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF284800).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.chevron_left, color: Color(0xFF284800), size: 20),
                ),
              ),
              const SizedBox(width: 20),
              Text(
                _getMonthName(_currentMonth) + ', $_currentYear',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 20),
              IconButton(
                onPressed: () {
                  setState(() {
                    if (_currentMonth == 12) {
                      _currentMonth = 1;
                      _currentYear++;
                    } else {
                      _currentMonth++;
                    }
                  });
                },
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF284800).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.chevron_right, color: Color(0xFF284800), size: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Day selection
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _buildDayChips(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDayChip(String text, int day, bool isSelected, {bool isDisabled = false}) {
    return GestureDetector(
      onTap: isDisabled ? null : () {
        setState(() {
          _selectedDate = DateTime(_currentYear, _currentMonth, day);
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected 
            ? const Color(0xFF284800) 
            : isDisabled 
              ? Colors.grey[300] 
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected 
              ? const Color(0xFF284800) 
              : Colors.grey[300]!,
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected 
              ? Colors.white 
              : isDisabled 
                ? Colors.grey[500] 
                : Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildTimeSelectionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F7F7),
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
          const Text(
            'Select Time',
            style: TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          
          // Time selection
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _buildTimeChips(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeChip(String time, bool isSelected, {bool isDisabled = false}) {
    return GestureDetector(
      onTap: isDisabled ? null : () {
        setState(() {
          _selectedTime = time;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected 
            ? const Color(0xFF284800) 
            : isDisabled 
              ? Colors.grey[300] 
              : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected 
              ? const Color(0xFF284800) 
              : isDisabled 
                ? Colors.transparent 
                : Colors.grey[300]!,
          ),
        ),
        child: Text(
          time,
          style: TextStyle(
            color: isSelected 
              ? Colors.white 
              : isDisabled 
                ? Colors.grey[500] 
                : Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSection() {
    return Column(
      children: [
        // Repeat checkbox
        Row(
          children: [
            Checkbox(
              value: _isRepeatWeekly,
              onChanged: (value) {
                setState(() {
                  _isRepeatWeekly = value ?? false;
                });
              },
              activeColor: const Color(0xFF284800),
            ),
            const Text(
              'Repeat this schedule weekly.',
              style: TextStyle(
                color: Colors.black,
                fontSize: 14,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        
        // Save Schedule button
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton.icon(
            onPressed: () {
              // Navigate to confirmation screen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ScheduleConfirmationScreen(
                    selectedDate: _selectedDate,
                    selectedTime: _selectedTime,
                    shareLocation: _shareLocation,
                    repeatWeekly: _isRepeatWeekly,
                  ),
                ),
              );
            },
            icon: Image.asset(
              'asset/images/save_Icons.png',
              width: 20,
              height: 20,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.calendar_today, color: Colors.white, size: 20);
              },
            ),
            label: const Text(
              'Save Schedule',
              style: TextStyle(
                color: Color(0xFFFFFFFF),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF284800),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
          ),
        ),
      ],
    );
  }

  // Helper method to get month name
  String _getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }

  // Helper method to build day chips dynamically
  List<Widget> _buildDayChips() {
    List<Widget> chips = [];
    int daysInMonth = DateTime(_currentYear, _currentMonth + 1, 0).day;
    
    for (int day = 1; day <= daysInMonth; day++) {
      DateTime date = DateTime(_currentYear, _currentMonth, day);
      // Fix weekday calculation (DateTime.weekday: 1=Monday, 7=Sunday)
      List<String> dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      String dayName = dayNames[date.weekday - 1]; // Direct mapping without modulo
      bool isSelected = _selectedDate.day == day && 
                     _selectedDate.month == _currentMonth && 
                     _selectedDate.year == _currentYear;
      // Remove past date restriction for scheduling - allow all future dates
      bool isPast = false;
      
      print('Day $day: $dayName, selected: $isSelected, disabled: $isPast');
      
      chips.add(
        _buildDayChip('$dayName $day', day, isSelected, isDisabled: isPast),
      );
      
      if (day < daysInMonth) {
        chips.add(const SizedBox(width: 8));
      }
    }
    
    return chips;
  }

  // Helper method to build time chips dynamically
  List<Widget> _buildTimeChips() {
    List<Widget> chips = [];
    
    for (int i = 0; i < _availableTimes.length; i++) {
      String time = _availableTimes[i];
      bool isSelected = time == _selectedTime;
      
      chips.add(
        _buildTimeChip(time, isSelected),
      );
      
      if (i < _availableTimes.length - 1) {
        chips.add(const SizedBox(width: 8));
      }
    }
    
    return chips;
  }
}
