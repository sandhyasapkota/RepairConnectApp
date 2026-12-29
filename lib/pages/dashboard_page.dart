import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/pages/bottom_pages/bookings_page.dart';
import 'package:repair_connect/pages/bottom_pages/chat_page.dart';
import 'package:repair_connect/pages/bottom_pages/explore_page.dart';
import 'package:repair_connect/pages/bottom_pages/home_page.dart';
import 'package:repair_connect/pages/bottom_pages/profile_page.dart';
import 'package:repair_connect/theme/theme_data.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const _navigationItems = [
    _NavigationItem(label: 'Home', asset: 'home.svg'),
    _NavigationItem(label: 'Explore', asset: 'search.svg'),
    _NavigationItem(label: 'Bookings', asset: 'calendar.svg'),
    _NavigationItem(label: 'Chat', asset: 'chat.svg'),
    _NavigationItem(label: 'Profile', asset: 'profile.svg'),
  ];

  static const _pages = [
    CustomerHomePage(),
    CustomerExplorePage(),
    CustomerBookingsPage(),
    CustomerChatPage(),
    CustomerProfilePage(),
  ];  

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 68,
            child: Row(
              children: [
                for (var index = 0; index < _navigationItems.length; index++)
                  Expanded(
                    child: _NavigationButton(
                      item: _navigationItems[index],
                      selected: index == _selectedIndex,
                      onTap: () => setState(() => _selectedIndex = index),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavigationButton extends StatelessWidget {
  const _NavigationButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final _NavigationItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.secondaryText;

    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            'assets/icons/customer_home/${item.asset}',
            width: 22,
            height: 22,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
          const SizedBox(height: 4),
          Text(
            item.label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavigationItem {
  const _NavigationItem({required this.label, required this.asset});

  final String label;
  final String asset;
}
