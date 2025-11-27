import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/core/providers/core_providers.dart';
import 'package:lgp_field/features/attendance/presentation/widgets/attendance_card.dart';
import 'package:lgp_field/features/location/presentation/widgets/mileage_card.dart';
import 'package:lgp_field/features/security/presentation/providers/security_provider.dart';
import 'package:go_router/go_router.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final securityState = ref.watch(securityNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: () {
              ref.read(syncNotifierProvider.notifier).sync();
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => context.push('/profile'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (securityState.hasValue &&
                (securityState.value!['isRooted'] == true ||
                    securityState.value!['isEmulator'] == true))
              Container(
                width: double.infinity,
                color: Colors.red.shade100,
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    const Icon(Icons.warning, color: Colors.red),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        securityState.value!['isRooted'] == true
                            ? 'Device is Rooted/Jailbroken. Security Risk!'
                            : 'Running on Emulator.',
                        style: TextStyle(
                          color: Colors.red.shade900,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const AttendanceCard(),
            const SizedBox(height: 16),
            const MileageCard(),
            const SizedBox(height: 24),
            _DashboardActionCard(
              title: 'Tasks',
              icon: Icons.task,
              color: Colors.blue,
              onTap: () => context.push('/tasks'),
            ),
            const SizedBox(height: 16),
            _DashboardActionCard(
              title: 'Visits',
              icon: Icons.location_on,
              color: Colors.green, // Assuming a color for consistency
              onTap: () => context.push('/visits'),
            ),
            const SizedBox(height: 16),
            _DashboardActionCard(
              title: 'Leave',
              icon: Icons.calendar_today,
              color: Colors.purple,
              onTap: () => context.push('/leave'),
            ),
            const SizedBox(height: 16),
            _DashboardActionCard(
              title: 'Expenses',
              icon: Icons.attach_money,
              color: Colors.orange,
              onTap: () => context.push('/expenses'),
            ),
            const SizedBox(height: 16),
            _DashboardActionCard(
              title: 'Announcements',
              icon: Icons.campaign,
              color: Colors.teal,
              onTap: () => context.push('/announcements'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _DashboardActionCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
