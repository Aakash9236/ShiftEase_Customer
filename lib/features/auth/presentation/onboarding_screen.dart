import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const _slides = [
    WelcomeSlideData(
      badgeLabel: 'Home Services',
      statPill: '4.9 â˜… Avg Rating â€¢ Background-Verified Pros',
      statIcon: Icons.verified_user_rounded,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/37/Electrician_Working.jpg/960px-Electrician_Working.jpg',
      fallbackIcon: Icons.home_repair_service_rounded,
      title: 'Trusted Home Services',
      subtitle:
          'Book vetted electricians, plumbers, AC technicians, and specialists with transparent upfront pricing.',
      features: [
        WelcomeFeatureItem(
          icon: Icons.calculate_outlined,
          title: 'Instant Fare Estimate',
          subtitle: 'Review service rates, visiting charges & GST before confirming',
          accentColor: Color(0xFF2563EB),
        ),
        WelcomeFeatureItem(
          icon: Icons.verified_outlined,
          title: 'KYC-Checked Technicians',
          subtitle: 'Every service pro passes identity and skill verification',
          accentColor: Color(0xFF22C55E),
        ),
        WelcomeFeatureItem(
          icon: Icons.event_available_rounded,
          title: 'Schedule on Your Time',
          subtitle: 'Book immediate slots or pick a date weeks ahead',
          accentColor: Color(0xFF14B8A6),
        ),
      ],
    ),
    WelcomeSlideData(
      badgeLabel: 'Relocation & Fleet',
      statPill: 'Custom Inventory â€¢ Helpers & Vehicle Included',
      statIcon: Icons.local_shipping_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1794230751709-bec47921710d?auto=format&fit=crop&w=960&q=80',
      fallbackIcon: Icons.moving_rounded,
      title: 'Stress-Free Shifting & Rentals',
      subtitle:
          'Customize furniture inventory, packing materials, floor labor, and commercial vehicles in one checkout.',
      features: [
        WelcomeFeatureItem(
          icon: Icons.inventory_2_outlined,
          title: 'Room-by-Room Inventory',
          subtitle: 'Volume-accurate item selection with optional packing care',
          accentColor: Color(0xFF14B8A6),
        ),
        WelcomeFeatureItem(
          icon: Icons.apartment_rounded,
          title: 'Floor & Elevator Planning',
          subtitle: 'Smart helper calculation for seamless pickup & drop',
          accentColor: Color(0xFF2563EB),
        ),
        WelcomeFeatureItem(
          icon: Icons.local_offer_outlined,
          title: 'Promo Codes & Breakdown',
          subtitle: 'Apply coupons like WELCOME20 for instant savings',
          accentColor: Color(0xFFF59E0B),
        ),
      ],
    ),
    WelcomeSlideData(
      badgeLabel: 'Live GPS & Pay',
      statPill: 'Real-Time Telemetry â€¢ Secure Multi-Mode Pay',
      statIcon: Icons.sensors_rounded,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/4c/Smartphone_mounted_on_car_dashboard_during_a_drive_in_a_modern_vehicle_with_a_focus_on_navigation_use.jpg/960px-Smartphone_mounted_on_car_dashboard_during_a_drive_in_a_modern_vehicle_with_a_focus_on_navigation_use.jpg',
      fallbackIcon: Icons.my_location_rounded,
      title: 'Real-Time Live Tracking',
      subtitle:
          'Track your assigned partner or technician live on every milestone from dispatch through verified completion.',
      features: [
        WelcomeFeatureItem(
          icon: Icons.timeline_rounded,
          title: 'Live Milestone Updates',
          subtitle: 'Instant alerts for Assigned, On The Way, Arrived & In Progress',
          accentColor: Color(0xFF8B5CF6),
        ),
        WelcomeFeatureItem(
          icon: Icons.account_balance_wallet_outlined,
          title: 'UPI, Cards, Wallet & Cash',
          subtitle: 'Protected checkout with itemized receipts and refunds',
          accentColor: Color(0xFF22C55E),
        ),
        WelcomeFeatureItem(
          icon: Icons.star_rate_rounded,
          title: 'Verified Customer Ratings',
          subtitle: 'Share feedback directly after completion to rate service quality',
          accentColor: Color(0xFFF59E0B),
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return WelcomeShowcaseView(
      slides: _slides,
      finalCtaLabel: 'Get Started',
      onFinish: () => context.go('/login'),
    );
  }
}
