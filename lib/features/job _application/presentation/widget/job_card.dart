import 'package:flutter/material.dart';
import 'package:job_tracker/features/job%20_application/domain/entity/job_entity.dart';

class JobCard extends StatelessWidget {
  final JobEntity job;
  final VoidCallback onTap;

  const JobCard({super.key, required this.job, required this.onTap});

  Color _getStatusColor(JobStatus status) {
    switch (status) {
      case JobStatus.applied:
        return Colors.blue;
      case JobStatus.interview:
        return Colors.orange;
      case JobStatus.rejected:
        return Colors.red;
      case JobStatus.offer:
        return Colors.green;
    }
  }

  IconData _getStatusIcon(JobStatus status) {
    switch (status) {
      case JobStatus.applied:
        return Icons.send_rounded;
      case JobStatus.interview:
        return Icons.people_rounded;
      case JobStatus.rejected:
        return Icons.close_rounded;
      case JobStatus.offer:
        return Icons.celebration_rounded;
    }
  }

  String _getStatusLabel(JobStatus status) {
    switch (status) {
      case JobStatus.applied:
        return 'Applied';
      case JobStatus.interview:
        return 'Interview';
      case JobStatus.rejected:
        return 'Rejected';
      case JobStatus.offer:
        return 'Offer';
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(job.status);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Icon, Company, Role, Status Badge
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.business_rounded,
                      color: statusColor,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          job.companyName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          job.role,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getStatusIcon(job.status),
                          size: 16,
                          color: statusColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _getStatusLabel(job.status),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: statusColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Footer: Date and Notes indicator
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 14,
                    color: Colors.grey.shade500,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Applied: ${job.dateApplied.day}/${job.dateApplied.month}/${job.dateApplied.year}',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                  if (job.notes != null && job.notes!.isNotEmpty) ...[
                    const Spacer(),
                    Icon(
                      Icons.notes_rounded,
                      size: 14,
                      color: Colors.grey.shade500,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Has notes',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
