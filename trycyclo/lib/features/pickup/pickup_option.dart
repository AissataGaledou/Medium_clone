import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/profile_completion_banner.dart';
import '../../core/widgets/safe_image_asset.dart';
import '../bins/bin_type.dart' as bins;
import 'screens/schedule_pickup_screen.dart';
import 'screens/requests_screen.dart';
import 'screens/profile_screen.dart';

class CustomIconWidget extends StatelessWidget {
  final String assetPath;
  final IconData fallbackIcon;
  final double size;

  const CustomIconWidget({
    super.key,
    required this.assetPath,
    required this.fallbackIcon,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      // For web, try a different approach
      return Image.network(
        'assets/$assetPath',
        width: size,
        height: size,
        errorBuilder: (context, error, stackTrace) {
          return Icon(fallbackIcon, size: size);
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Icon(fallbackIcon, size: size);
        },
      );
    } else {
      // For mobile, use asset
      return Image.asset(
        assetPath,
        width: size,
        height: size,
        errorBuilder: (context, error, stackTrace) {
          return Icon(fallbackIcon, size: size);
        },
      );
    }
  }
}

class SelectBinTypeScreen extends StatefulWidget {
  const SelectBinTypeScreen({super.key});

  @override
  State<SelectBinTypeScreen> createState() => _SelectBinTypeScreenState();
}

  class _SelectBinTypeScreenState extends State<SelectBinTypeScreen> {
  
  static const String _userName = 'Kamal';
  bool _showProfileBanner = true;

  void _handleNotificationTap() {
    // TODO: Implement notification navigation
  }

  void _handleProfileBannerClose() {
    setState(() {
      _showProfileBanner = false;
    });
  }

  void _handleProfileSetup() {
    // TODO: Implement profile setup navigation
  }

  void _handleRequestPickup(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const bins.SelectBinTypeScreen(),
      ),
    );
  }

  void _handleSchedulePickup(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SchedulePickupScreen(),
      ),
    );
  }

  void _handleBottomNavTap(int index, BuildContext context) {
    switch (index) {
      case 0: // Home - already on home
        break;
      case 1: // Requests
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const RequestsScreen(),
          ),
        );
        break;
      case 2: // Profile
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ProfileScreen(),
          ),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        leading: Padding(
          padding: const EdgeInsets.all(AppConstants.iconPadding),
          child: Container(
            width: 85,
            height: 85,
            child: SafeImageAsset(
              imagePath: AppConstants.logoPath,
              height: 85,
              width: 85,
              fit: BoxFit.contain,
            ),
          ),
        ),
        title: Text('${AppConstants.welcomePrefix} $_userName'),
        actions: [
          Semantics(
            label: 'View notifications',
            child: IconButton(
              icon: Icon(Icons.notifications_outlined),
              onPressed: _handleNotificationTap,
              tooltip: 'Notifications',
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        children: [
          if (_showProfileBanner) ...[
            ProfileCompletionBanner(
              onClose: _handleProfileBannerClose,
              onSetupTap: _handleProfileSetup,
            ),
            const SizedBox(height: AppConstants.sectionSpacing),
          ],
          Text(
            AppConstants.choosePickupOptionTitle,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppConstants.smallSpacing),
          Text(
            AppConstants.choosePickupOptionSubtitle,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: AppConstants.sectionSpacing),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: BinTypeCard(
                  title: AppConstants.requestPickupTitle,
                  assetImage: AppConstants.requestPickupImagePath,
                  onTap: () => _handleRequestPickup(context),
                ),
              ),
              const SizedBox(width: AppConstants.defaultPadding),
              Expanded(
                child: BinTypeCard(
                  title: AppConstants.schedulePickupTitle,
                  assetImage: AppConstants.schedulePickupImagePath,
                  onTap: () => _handleSchedulePickup(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.bottomNavSpacing),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) => _handleBottomNavTap(index, context),
        selectedItemColor: const Color(0xFF284800), // Brand green for selected
        unselectedItemColor: Colors.grey, // Grey for unselected
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            tooltip: 'Home',
          ),
          BottomNavigationBarItem(
            icon: ColorFiltered(
              colorFilter: ColorFilter.mode(
                Colors.grey, // Default unselected color
                BlendMode.srcIn,
              ),
              child: Image.asset(
                'asset/images/request_icon.png',
                width: 24,
                height: 24,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.request_page, size: 24);
                },
              ),
            ),
            activeIcon: ColorFiltered(
              colorFilter: const ColorFilter.mode(
                Color(0xFF284800), // Brand green for selected
                BlendMode.srcIn,
              ),
              child: Image.asset(
                'asset/images/request_icon.png',
                width: 24,
                height: 24,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.request_page, size: 24, color: Color(0xFF284800));
                },
              ),
            ),
            label: 'Requests',
            tooltip: 'Requests',
          ),
          BottomNavigationBarItem(
            icon: ColorFiltered(
              colorFilter: ColorFilter.mode(
                Colors.grey, // Default unselected color
                BlendMode.srcIn,
              ),
              child: Image.asset(
                'asset/images/profile_icon.png',
                width: 24,
                height: 24,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.person, size: 24);
                },
              ),
            ),
            activeIcon: ColorFiltered(
              colorFilter: const ColorFilter.mode(
                Color(0xFF284800), // Brand green for selected
                BlendMode.srcIn,
              ),
              child: Image.asset(
                'asset/images/profile_icon.png',
                width: 24,
                height: 24,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.person, size: 24, color: Color(0xFF284800));
                },
              ),
            ),
            label: 'Profile',
            tooltip: 'Profile',
          ),
        ],
      ),
    );
  }
}

/// A card widget for displaying pickup type options
class BinTypeCard extends StatefulWidget {
  final String title;
  final String assetImage;
  final VoidCallback? onTap;

  const BinTypeCard({
    super.key,
    required this.title,
    required this.assetImage,
    this.onTap,
  });

  @override
  State<BinTypeCard> createState() => _BinTypeCardState();
}

class _BinTypeCardState extends State<BinTypeCard> {
  bool _isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        side: const BorderSide(
          color: Color(0xFF284800), // #284800 border color
          width: 2.0, // 2px border width
        ),
      ),
      clipBehavior: Clip.antiAlias,
      color: _isSelected ? const Color(0xFFACD69D).withOpacity(0.4) : Colors.white, // #ACD69D66 when selected
      child: InkWell(
        onTap: () {
          setState(() {
            _isSelected = !_isSelected;
          });
          if (widget.onTap != null) {
            widget.onTap!();
          }
          // Reset selection after navigation
          Future.delayed(const Duration(milliseconds: 500), () {
            if (mounted) {
              setState(() {
                _isSelected = false;
              });
            }
          });
        },
        splashColor: Colors.transparent,  // Disable splash effect
        highlightColor: Colors.transparent,  // Disable highlight effect
        hoverColor: Colors.transparent,     // Disable hover effect
        child: Semantics(
          button: true,
          label: widget.title,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: AppConstants.cardImageHeight,
                width: double.infinity,
                child: SafeImageAsset(
                  imagePath: widget.assetImage,
                  fit: BoxFit.contain,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppConstants.cardPadding),
                child: Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: AppConstants.cardTitleFontSize,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}