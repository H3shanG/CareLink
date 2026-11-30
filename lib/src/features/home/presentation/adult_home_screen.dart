import 'package:flutter/material.dart';
import 'package:carelink/l10n/app_localizations.dart';
import '../../../core/localization/service_search.dart';

import '../../requests/presentation/urgent_request_screen.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/routes/route_names.dart';
import '../../blood_donation/presentation/blood_donation_screen.dart';
import '../../equipment_rental/presentation/equipment_rental_screen.dart';
import '../../organ_donor/presentation/organ_donor_screen.dart';
import '../../profile/notifications/presentation/notifications_screen.dart';
import '../../profile/notifications/data/notification_service.dart';
import '../../requests/presentation/my_requests_screen.dart';
import '../../messages/presentation/messages_screen.dart';
import '../../../core/widgets/care_mode_switcher.dart';

const Color _danger = Color(0xFFE53935);

class AdultHomeScreen extends StatefulWidget {
  const AdultHomeScreen({super.key});

  @override
  State<AdultHomeScreen> createState() => _AdultHomeScreenState();
}

class _Routes {
  // static const caregiver = '/caregiver';
  static const pharmacy = '/pharmacy';
  static const emergency = '/emergency';
  static const equipmentRental = RouteNames.equipmentRental;
  static const organDonor = RouteNames.organDonor;
}

class _Service {
  final String label;
  final IconData icon;
  final Color color;
  final String route;
  final String Function(AppLocalizations) searchLabel;
  const _Service(this.label, this.icon, this.color, this.route, this.searchLabel);
}

class _AdultHomeScreenState extends State<AdultHomeScreen> {
  int _navIndex = 0;
  late final Stream<int> _unreadCount = NotificationService().getUnreadCount();

  String _searchQuery = '';
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  List<_Service> get _services => [
    _Service(
      l10n.homeBlood,
      Icons.water_drop,
      Color(0xFFE53935),
      RouteNames.bloodDonation,
      (strings) => strings.homeBlood,
    ),
    _Service(
      l10n.homeCaregiver,
      Icons.person,
      Color(0xFF43A047),
      RouteNames.caregiverList,
      (strings) => strings.homeCaregiver,
    ),
    _Service(
      l10n.homePharmacy,
      Icons.medication,
      Color(0xFF1E5BB8),
      _Routes.pharmacy,
      (strings) => strings.homePharmacy,
    ),
    _Service(
      l10n.homeEmergency,
      Icons.local_shipping,
      Color(0xFFE53935),
      _Routes.emergency,
      (strings) => strings.homeEmergency,
    ),
    _Service(
      l10n.homeEquipment,
      Icons.accessible,
      Color(0xFF1E5BB8),
      _Routes.equipmentRental,
      (strings) => strings.homeEquipment,
    ),
    _Service(
      l10n.homeOrgan,
      Icons.favorite,
      Color(0xFFE91E8C),
      _Routes.organDonor,
      (strings) => strings.homeOrgan,
    ),
  ];

  void _open(String route) => Navigator.pushNamed(context, route);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          children: [
            _buildHeader(),
            const SizedBox(height: 12),
            const CareModeSwitcher(isAdult: true),
            const SizedBox(height: 12),
            _buildSearchBar(),
            const SizedBox(height: 16),
            _buildUrgentBanner(),
            const SizedBox(height: 20),
            _buildSectionTitle(l10n.homeAdultServices),
            const SizedBox(height: 12),
            _buildServiceGrid(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.favorite, color: _danger, size: 30),
            const SizedBox(width: 8),
            const Text(
              'CareLink',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const Spacer(),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NotificationsScreen(),
                  ),
                );
              },

              icon: StreamBuilder<int>(
                stream: _unreadCount,
                builder: (context, snapshot) {
                  final count = snapshot.data ?? 0;

                  return Badge(
                    isLabelVisible: count > 0,
                    backgroundColor: Colors.red,
                    label: Text(count > 99 ? '99+' : '$count'),
                    child: const Icon(
                      Icons.notifications_none,
                      color: AppColors.textPrimary,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        Row(
          children: [
            const Icon(Icons.location_on, color: _danger, size: 16),
            const SizedBox(width: 4),
            Text(
              l10n.homeLocation,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textPrimary,
              ),
            ),
            const Icon(Icons.keyboard_arrow_down, size: 18),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      onChanged: (value) {
        setState(() {
          _searchQuery = value;
        });
      },
      decoration: InputDecoration(
        hintText: l10n.homeSearch,
        hintStyle: const TextStyle(
          fontSize: 13,
          color: AppColors.textSecondary,
        ),
        prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
      ),
    );
  }

  Widget _buildUrgentBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.12),
            AppColors.primary.withValues(alpha: 0.04),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homeUrgent,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  l10n.homeHere,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const UrgentRequestScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _danger,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 26,
                      vertical: 10,
                    ),
                  ),
                  child: Text(
                    l10n.homeRequestNow,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Image.asset(
            'assets/images/home/female_doctor.png',
            height: 100,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        TextButton(
          onPressed: () => _showAllServices(context),
          child: Text(l10n.homeSeeAll, style: const TextStyle(fontSize: 12)),
        ),
      ],
    );
  }

  Widget _buildServiceGrid() {
    final query = _searchQuery.trim().toLowerCase();

    final filteredServices = _services.where((service) {
      return matchesServiceSearch(query, service.searchLabel);
    }).toList();
    if (filteredServices.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(child: Text(l10n.mergeNoServices)),
      );
    }
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filteredServices.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, i) {
        final s = filteredServices[i];
        return InkWell(
          onTap: () => _open(s.route),
          borderRadius: BorderRadius.circular(14),
          child: Container(
            decoration: BoxDecoration(
              color: s.color.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(s.icon, color: s.color, size: 30),
                const SizedBox(height: 8),
                Text(
                  s.label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _navIndex,

      onTap: (i) {
        if (i == 1) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MyRequestsScreen()),
          );
        } else if (i == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MessagesScreen()),
          );
        } else if (i == 3) {
          Navigator.pushNamed(context, RouteNames.profile);
        } else {
          setState(() => _navIndex = i);
        }
      },

      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textSecondary,
      selectedFontSize: 11,
      unselectedFontSize: 11,
      items: [
        BottomNavigationBarItem(
          icon: const Icon(Icons.home),
          label: l10n.homeNav,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.receipt_long_outlined),
          label: l10n.cleanupNavRequests,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.chat_bubble_outline),
          label: l10n.homeMessages,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.person_outline),
          label: l10n.homeProfile,
        ),
      ],
    );
  }
}

void _showAllServices(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  final services = <Map<String, dynamic>>[
    {
      'title': l10n.homeBlood,
      'icon': Icons.bloodtype,
      'color': Colors.red,
      'screen': const BloodDonationScreen(),
    },
    {
      'title': l10n.homeCaregiver,
      'icon': Icons.person,
      'color': Colors.green,
      'screen': null,
    },
    {
      'title': l10n.homePharmacy,
      'icon': Icons.medication,
      'color': Colors.blue,
      'screen': null,
    },
    {
      'title': l10n.homeEmergency,
      'icon': Icons.local_shipping,
      'color': Colors.red,
      'screen': null,
    },
    {
      'title': l10n.homeEquipment,
      'icon': Icons.accessible,
      'color': Colors.indigo,
      'screen': const EquipmentRentalScreen(),
    },
    {
      'title': l10n.homeOrgan,
      'icon': Icons.favorite,
      'color': Colors.pink,
      'screen': const OrganDonorScreen(),
    },
  ];

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (sheetContext) => Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.homeAllAdult,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...services.map(
            (s) => ListTile(
              leading: Icon(s['icon'] as IconData, color: s['color'] as Color),
              title: Text(s['title'] as String),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.pop(sheetContext);
                final screen = s['screen'] as Widget?;
                if (screen != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => screen),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.homeComingSoon(s['title'] as String)),
                    ),
                  );
                }
              },
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}
