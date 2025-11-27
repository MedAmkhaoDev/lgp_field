import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/features/attendance/presentation/providers/attendance_provider.dart';

class AttendanceCard extends ConsumerWidget {
  const AttendanceCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final attendanceState = ref.watch(attendanceNotifierProvider);
    final isCheckedIn = attendanceState.value ?? false;
    final isLoading = attendanceState.isLoading;

    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text('Attendance', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 24),
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCheckedIn
                    ? Colors.green.shade100
                    : Colors.blue.shade100,
                border: Border.all(
                  color: isCheckedIn ? Colors.green : Colors.blue,
                  width: 4,
                ),
              ),
              child: InkWell(
                onTap: isLoading
                    ? null
                    : () {
                        ref
                            .read(attendanceNotifierProvider.notifier)
                            .toggleAttendance();
                      },
                customBorder: const CircleBorder(),
                child: Center(
                  child: isLoading
                      ? const CircularProgressIndicator()
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              isCheckedIn
                                  ? Icons.check_circle_outline
                                  : Icons.fingerprint,
                              size: 48,
                              color: isCheckedIn ? Colors.green : Colors.blue,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              isCheckedIn ? 'Check Out' : 'Check In',
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    color: isCheckedIn
                                        ? Colors.green
                                        : Colors.blue,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStat(context, 'Start Time', '--:--'),
                _buildStat(context, 'Duration', '--:--'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(BuildContext context, String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: Colors.grey),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
