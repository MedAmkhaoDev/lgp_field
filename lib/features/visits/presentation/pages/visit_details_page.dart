import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:lgp_field/features/visits/domain/entities/visit.dart';
import 'package:lgp_field/features/visits/presentation/providers/visits_provider.dart';
import 'package:path_provider/path_provider.dart';
import 'package:signature/signature.dart';
import 'package:uuid/uuid.dart';

class VisitDetailsPage extends ConsumerWidget {
  final String visitId;

  const VisitDetailsPage({super.key, required this.visitId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visitsState = ref.watch(visitsNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Visit Details')),
      body: visitsState.when(
        data: (visits) {
          final visit = visits.firstWhere(
            (v) => v.id == visitId,
            orElse: () => Visit(
              id: '0',
              clientName: 'Unknown',
              address: '',
              date: DateTime.now(),
              status: VisitStatus.cancelled,
            ),
          );

          if (visit.id == '0') {
            return const Center(child: Text('Visit not found'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context, visit),
                const SizedBox(height: 24),
                _buildDetails(context, visit),
                const SizedBox(height: 32),
                _buildEvidence(context, ref, visit),
                const SizedBox(height: 32),
                _buildActions(context, ref, visit),
              ],
            ),
          );
        },
        error: (error, stack) => Center(child: Text('Error: $error')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  Widget _buildEvidence(BuildContext context, WidgetRef ref, Visit visit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Evidence', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        if (visit.photoPath != null) ...[
          Text('Photo', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              File(visit.photoPath!),
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 16),
        ],
        if (visit.signaturePath != null) ...[
          Text('Signature', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                File(visit.signaturePath!),
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
        if (visit.status != VisitStatus.completed &&
            visit.status != VisitStatus.cancelled)
          FilledButton.icon(
            onPressed: () async {
              final picker = ImagePicker();
              final image = await picker.pickImage(source: ImageSource.camera);
              if (image != null) {
                final updatedVisit = visit.copyWith(photoPath: image.path);
                await ref
                    .read(visitsNotifierProvider.notifier)
                    .addVisit(updatedVisit);
              }
            },
            icon: const Icon(Icons.camera_alt),
            label: const Text('Take Photo'),
            style: FilledButton.styleFrom(backgroundColor: Colors.blueGrey),
          ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, Visit visit) {
    return Row(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: _getStatusColor(visit.status).withValues(alpha: 0.1),
          child: Icon(
            _getStatusIcon(visit.status),
            color: _getStatusColor(visit.status),
            size: 30,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                visit.clientName,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getStatusColor(visit.status).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  visit.status.name.toUpperCase(),
                  style: TextStyle(
                    color: _getStatusColor(visit.status),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetails(BuildContext context, Visit visit) {
    final dateFormat = DateFormat('EEEE, MMM d, y • h:mm a');
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildDetailRow(
              Icons.location_on_outlined,
              'Address',
              visit.address,
            ),
            const Divider(height: 24),
            _buildDetailRow(
              Icons.access_time,
              'Scheduled Time',
              dateFormat.format(visit.date),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.grey),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(height: 4),
              Text(value, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActions(BuildContext context, WidgetRef ref, Visit visit) {
    if (visit.status == VisitStatus.completed ||
        visit.status == VisitStatus.cancelled) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (visit.status == VisitStatus.pending)
          FilledButton.icon(
            onPressed: () {
              ref
                  .read(visitsNotifierProvider.notifier)
                  .updateStatus(visit.id, VisitStatus.inProgress);
            },
            icon: const Icon(Icons.play_arrow),
            label: const Text('Start Visit'),
            style: FilledButton.styleFrom(padding: const EdgeInsets.all(16)),
          ),
        if (visit.status == VisitStatus.inProgress)
          FilledButton.icon(
            onPressed: () => _showSignatureDialog(context, ref, visit),
            icon: const Icon(Icons.check),
            label: const Text('Complete Visit'),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.green,
              padding: const EdgeInsets.all(16),
            ),
          ),
      ],
    );
  }

  Future<void> _showSignatureDialog(
    BuildContext context,
    WidgetRef ref,
    Visit visit,
  ) async {
    final SignatureController controller = SignatureController(
      penStrokeWidth: 3,
      penColor: Colors.black,
      exportBackgroundColor: Colors.white,
    );

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Client Signature'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Please ask the client to sign below:'),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Signature(
                controller: controller,
                height: 200,
                width: 300,
                backgroundColor: Colors.grey.shade100,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              controller.clear();
            },
            child: const Text('Clear'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              if (controller.isNotEmpty) {
                final Uint8List? data = await controller.toPngBytes();
                if (data != null) {
                  final directory = await getApplicationDocumentsDirectory();
                  final path = '${directory.path}/${const Uuid().v4()}.png';
                  final file = File(path);
                  await file.writeAsBytes(data);

                  final updatedVisit = visit.copyWith(
                    status: VisitStatus.completed,
                    signaturePath: path,
                  );

                  await ref
                      .read(visitsNotifierProvider.notifier)
                      .addVisit(updatedVisit);

                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                }
              }
            },
            child: const Text('Complete'),
          ),
        ],
      ),
    );
    controller.dispose();
  }

  Color _getStatusColor(VisitStatus status) {
    switch (status) {
      case VisitStatus.pending:
        return Colors.orange;
      case VisitStatus.inProgress:
        return Colors.blue;
      case VisitStatus.completed:
        return Colors.green;
      case VisitStatus.cancelled:
        return Colors.red;
    }
  }

  IconData _getStatusIcon(VisitStatus status) {
    switch (status) {
      case VisitStatus.pending:
        return Icons.schedule;
      case VisitStatus.inProgress:
        return Icons.play_arrow;
      case VisitStatus.completed:
        return Icons.check;
      case VisitStatus.cancelled:
        return Icons.cancel;
    }
  }
}
