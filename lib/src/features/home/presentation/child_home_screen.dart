import 'package:flutter/material.dart';
import 'package:carelink/l10n/app_localizations.dart';

import '../../../core/localization/service_search.dart';

import '../../../core/constants/app_colors.dart';

import '../../profile/notifications/presentation/notifications_screen.dart';
import '../../profile/notifications/data/notification_service.dart';
import '../../../core/routes/route_names.dart';
import 'child_my_requests_screen.dart';
import 'sick_child_care_screen.dart';
import 'baby_health_record_screen.dart';
import 'pediatric_medicine_screen.dart';
import 'baby_equipment_rental_screen.dart';
import 'pediatrician_locator_screen.dart';
import 'emergency_transport_screen.dart';
import '../../messages/presentation/messages_screen.dart';
import '../../../core/widgets/care_mode_switcher.dart';

class ChildHomeScreen extends StatefulWidget {
  const ChildHomeScreen({super.key});

  @override
  State<ChildHomeScreen> createState() => _ChildHomeScreenState();
}

class _ChildHomeScreenState extends State<ChildHomeScreen> {
  late final Stream<int> _unreadCount = NotificationService().getUnreadCount();
  String _searchQuery = '';
  void _showAllServices(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final services = <Map<String, dynamic>>[
      {
        'title': l10n.homeSickChild,
        'icon': Icons.medical_services_outlined,
        'color': Colors.pink,
        'screen': const SickChildCareScreen(),
      },
      {
        'title': l10n.homeBabyRecord,
        'icon': Icons.description_outlined,
        'color': Colors.teal,
        'screen': const BabyHealthRecordScreen(),
      },
      {
        'title': l10n.homePediatricMedicine,
        'icon': Icons.medication,
        'color': Colors.purple,
        'screen': const PediatricMedicineScreen(),
      },
      {
        'title': l10n.homeBabyEquipment,
        'icon': Icons.child_friendly,
        'color': Colors.blue,
        'screen': const BabyEquipmentRentalScreen(),
      },
      {
        'title': l10n.homePediatrician,
        'icon': Icons.location_on,
        'color': Colors.green,
        'screen': const PediatricianLocatorScreen(),
      },
      {
        'title': l10n.homeEmergency,
        'icon': Icons.local_shipping,
        'color': Colors.red,
        'screen': const EmergencyTransportScreen(),
      },
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.finalMergeChildServices,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                ...services.map(
                  (s) => ListTile(
                    leading: Icon(
                      s['icon'] as IconData,
                      color: s['color'] as Color,
                    ),
                    title: Text(s['title'] as String),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.pop(sheetContext);

                      final screen = s['screen'] as Widget;

                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => screen),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final services = [
      {
        'name': l10n.homeSickChild,
        'searchLabel': (AppLocalizations strings) => strings.homeSickChild,
        'icon': Icons.medical_services_outlined,
        'color': Colors.pink,
      },
      {
        'name': l10n.homeBabyRecord,
        'searchLabel': (AppLocalizations strings) => strings.homeBabyRecord,
        'icon': Icons.description_outlined,
        'color': Colors.teal,
      },
      {
        'name': l10n.homePediatricMedicine,
        'searchLabel': (AppLocalizations strings) =>
            strings.homePediatricMedicine,
        'icon': Icons.medication_outlined,
        'color': Colors.purple,
      },
      {
        'name': l10n.homeBabyEquipment,
        'searchLabel': (AppLocalizations strings) => strings.homeBabyEquipment,
        'icon': Icons.child_friendly,
        'color': Colors.blue,
      },
      {
        'name': l10n.homePediatrician,
        'searchLabel': (AppLocalizations strings) => strings.homePediatrician,
        'icon': Icons.location_on,
        'color': Colors.green,
      },
      {
        'name': l10n.homeEmergency,
        'searchLabel': (AppLocalizations strings) => strings.homeEmergency,
        'icon': Icons.local_shipping,
        'color': Colors.red,
      },
    ];

    final query = _searchQuery.trim().toLowerCase();

    final filteredServices = services.where((service) {
      return matchesServiceSearch(
        query,
        service['searchLabel'] as String Function(AppLocalizations),
      );
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // CareLink header
              Row(
                children: [
                  const Icon(Icons.favorite, color: Colors.redAccent, size: 30),
                  const SizedBox(width: 8),
                  const Text(
                    'CareLink',
                    style: TextStyle(
                      fontSize: 24,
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
                          child: const Icon(Icons.notifications_none),
                        );
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              Row(
                children: [
                  const Icon(Icons.location_on, size: 17),
                  const SizedBox(width: 5),
                  Text(l10n.homeLocation),
                  const Icon(Icons.keyboard_arrow_down),
                ],
              ),

              const SizedBox(height: 20),
              const CareModeSwitcher(isAdult: false),
              const SizedBox(height: 12),
              // Search bar
              TextField(
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: l10n.homeSearch,
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Promotional banner
              Container(
                constraints: const BoxConstraints(minHeight: 140),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE7EA),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            l10n.homeHappyChild,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.homeTrustedCare,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        'assets/images/onboarding/child_care.png',
                        width: 120,
                        height: 115,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Services heading
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      l10n.homeChildServices,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => _showAllServices(context),
                    child: Text(l10n.homeSeeAll),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Service grid
              if (filteredServices.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.search_off,
                        size: 48,
                        color: Colors.grey,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        l10n.mergeNoServices,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        l10n.mergeTryKeyword,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredServices.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.78,
                  ),

                  itemBuilder: (context, index) {
                    final service = filteredServices[index];
                    final originalIndex = services.indexOf(service);

                    return InkWell(
                      borderRadius: BorderRadius.circular(15),

                      onTap: () {
                        if (originalIndex == 0) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SickChildCareScreen(),
                            ),
                          );
                        } else if (originalIndex == 1) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const BabyHealthRecordScreen(),
                            ),
                          );
                        } else if (originalIndex == 2) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const PediatricMedicineScreen(),
                            ),
                          );
                        } else if (originalIndex == 3) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const BabyEquipmentRentalScreen(),
                            ),
                          );
                        } else if (originalIndex == 4) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const PediatricianLocatorScreen(),
                            ),
                          );
                        } else if (originalIndex == 5) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const EmergencyTransportScreen(),
                            ),
                          );
                        }
                      },

                      child: Container(
                        decoration: BoxDecoration(
                          color: index.isEven
                              ? const Color(0xFFFFF0F5)
                              : const Color(0xFFEAF8F4),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              service['icon'] as IconData,
                              size: 30,
                              color: service['color'] as Color,
                            ),
                            const SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              child: Text(
                                service['name'] as String,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),

      // Bottom navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ChildMyRequestsScreen(),
              ),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MessagesScreen()),
            );
          } else if (index == 3) {
            Navigator.pushNamed(context, RouteNames.profile);
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: l10n.homeNav,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.assignment_outlined),
            label: l10n.cleanupNavRequests,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.message_outlined),
            label: l10n.homeMessages,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            label: l10n.homeProfile,
          ),
        ],
      ),
    );
  }
}
