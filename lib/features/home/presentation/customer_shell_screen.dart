import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bookings/presentation/bookings_tab.dart';
import '../../notifications/presentation/notifications_screen.dart';
import '../../profile/presentation/profile_tab.dart';
import '../bloc/customer_cubits.dart';
import 'home_tab.dart';

class CustomerShellScreen extends StatefulWidget {
  const CustomerShellScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  State<CustomerShellScreen> createState() => _CustomerShellScreenState();
}

class _CustomerShellScreenState extends State<CustomerShellScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      context.read<CustomerNavCubit>().selectTab(widget.initialTab);
      context.read<CoreServices>().socketService.connect();
      context.read<HomeCatalogCubit>().loadAll();
      context.read<BookingsListCubit>().load(page: 1);
      context.read<NotificationsCubit>().load(page: 1);
      context.read<CustomerProfileCubit>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final socketState = context.watch<SocketCubit>().state;
    final unreadCount =
        context.watch<NotificationsCubit>().state.meta.unreadCount ?? 0;
    final activeIndex = context.watch<CustomerNavCubit>().state;
    final isTablet = AppSpacing.isTablet(context);

    const pages = [
      HomeTab(),
      BookingsTab(),
      NotificationsTab(),
      ProfileTab(),
    ];

    final navItems = [
      const AppBottomNavItem(
        icon: Icons.home_outlined,
        selectedIcon: Icons.home_rounded,
        label: 'Home',
      ),
      const AppBottomNavItem(
        icon: Icons.receipt_long_outlined,
        selectedIcon: Icons.receipt_long_rounded,
        label: 'Orders',
      ),
      AppBottomNavItem(
        icon: Icons.notifications_outlined,
        selectedIcon: Icons.notifications_rounded,
        label: 'Updates',
        badgeCount: unreadCount,
      ),
      const AppBottomNavItem(
        icon: Icons.person_outline_rounded,
        selectedIcon: Icons.person_rounded,
        label: 'Profile',
      ),
    ];

    final body = Column(
      children: [
        OfflineBanner(
          visible: socketState == RealtimeConnectionState.reconnecting,
          message: 'Reconnecting live booking updates...',
        ),
        Expanded(
          child: IndexedStack(
            index: activeIndex,
            children: pages,
          ),
        ),
      ],
    );

    if (isTablet) {
      return Scaffold(
        body: SafeArea(
          child: Row(
            children: [
              NavigationRail(
                selectedIndex: activeIndex,
                onDestinationSelected: (i) =>
                    context.read<CustomerNavCubit>().selectTab(i),
                labelType: NavigationRailLabelType.all,
                destinations: [
                  const NavigationRailDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home_rounded),
                    label: Text('Home'),
                  ),
                  const NavigationRailDestination(
                    icon: Icon(Icons.receipt_long_outlined),
                    selectedIcon: Icon(Icons.receipt_long_rounded),
                    label: Text('Orders'),
                  ),
                  NavigationRailDestination(
                    icon: Badge(
                      isLabelVisible: unreadCount > 0,
                      label: Text('$unreadCount'),
                      child: const Icon(Icons.notifications_outlined),
                    ),
                    selectedIcon: Badge(
                      isLabelVisible: unreadCount > 0,
                      label: Text('$unreadCount'),
                      child: const Icon(Icons.notifications_rounded),
                    ),
                    label: const Text('Updates'),
                  ),
                  const NavigationRailDestination(
                    icon: Icon(Icons.person_outline_rounded),
                    selectedIcon: Icon(Icons.person_rounded),
                    label: Text('Profile'),
                  ),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: body),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: body,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: activeIndex,
        onTap: (i) => context.read<CustomerNavCubit>().selectTab(i),
        items: navItems,
      ),
    );
  }
}
