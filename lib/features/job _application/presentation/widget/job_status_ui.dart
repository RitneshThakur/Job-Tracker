// utils/job_status_ui.dart
import 'package:flutter/material.dart';
import 'package:job_tracker/features/job%20_application/domain/entity/job_entity.dart';

class JobStatusUI {
  static Color color(JobStatus status) {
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

  static IconData icon(JobStatus status) {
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

  static String label(JobStatus status) {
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
}
