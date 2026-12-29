import 'package:flutter_svg/flutter_svg.dart';
import 'package:hamro_deals/pages/bottom_pages/account_page.dart';
import 'package:hamro_deals/pages/bottom_pages/browse_page.dart';
import 'package:hamro_deals/pages/bottom_pages/chats_page.dart';
import 'package:hamro_deals/pages/bottom_pages/home_page.dart';
import 'package:hamro_deals/pages/bottom_pages/sell_page.dart';
import 'package:hamro_deals/theme/theme_data.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const _navigationItems = [
    _NavigationItem(label: 'Home', asset: 'assets/icons/home_nav_house.svg'),
    _NavigationItem(label: 'Browse', asset: 'assets/icons/home_nav_browse.svg'),
    _NavigationItem(
      label: 'Sell',
      asset: 'assets/icons/home_nav_plus.svg',
      isSell: true,
    ),
    _NavigationItem(label: 'Chats', asset: 'assets/icons/home_nav_chat.svg'),
    _NavigationItem(
      label: 'Account',
      asset: 'assets/icons/home_nav_account.svg',
    ),
  ];

  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildBrandHeader(),
            Expanded(
              child: IndexedStack(
                index: _selectedTab,
                children: [
                  HomePage(onSellTap: () => _selectTab(2)),
                  const BrowsePage(),
                  const SellPage(),
                  const ChatsPage(),
                  const AccountPage(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildBrandHeader() {
    return SizedBox(
      height: 58,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppTheme.blue,
                borderRadius: BorderRadius.circular(9),
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(
                'assets/icons/home_handshake.svg',
                width: 20,
                height: 20,
              ),
            ),
            const SizedBox(width: 8),
            const Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Hamro',
                    style: TextStyle(color: AppTheme.navy),
                  ),
                  TextSpan(
                    text: 'Deal',
                    style: TextStyle(color: AppTheme.blue),
                  ),
                ],
              ),
              style: TextStyle(fontSize: 21, height: 1),
            ),
            const Spacer(),
            _headerAction(
              asset: 'assets/icons/home_header_heart.svg',
              label: 'Saved listings',
              onTap: () => _selectTab(1),
            ),
            const SizedBox(width: 16),
            _headerAction(
              asset: 'assets/icons/home_bell.svg',
              label: 'Notifications',
              onTap: () => _selectTab(3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _headerAction({
    required String asset,
    required String label,
    required VoidCallback onTap,
  }) {
    return Semantics(
      button: true,
      label: label,
      child: InkResponse(
        onTap: onTap,
        radius: 22,
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: SvgPicture.asset(asset, width: 20, height: 20),
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppTheme.border)),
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
                    selected: index == _selectedTab,
                    onTap: () => _selectTab(index),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _selectTab(int index) {
    setState(() => _selectedTab = index);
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
    final color = selected || item.isSell ? AppTheme.blue : AppTheme.muted;

    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (item.isSell)
              Container(
                width: 32,
                height: 28,
                decoration: BoxDecoration(
                  color: AppTheme.blue,
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: SvgPicture.asset(item.asset, width: 16, height: 16),
              )
            else
              SvgPicture.asset(
                item.asset,
                width: 20,
                height: 20,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              ),
            const SizedBox(height: 4),
            Text(
              item.label,
              style: TextStyle(
                color: color,
                fontSize: 9,
                fontWeight: selected ? FontWeight.w500 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavigationItem {
  const _NavigationItem({
    required this.label,
    required this.asset,
    this.isSell = false,
  });

  final String label;
  final String asset;
  final bool isSell;
}
