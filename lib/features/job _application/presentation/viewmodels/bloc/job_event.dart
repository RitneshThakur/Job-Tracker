import 'package:job_tracker/features/job%20_application/domain/entity/job_entity.dart';

abstract class JobEvent {}

class LoadJobs extends JobEvent {}

class AddJob extends JobEvent {
  final String id;
  final String companyName;
  final String role;
  final JobStatus status;
  final DateTime dateApplied;
  final String? notes;
  AddJob({
    required this.id,
    required this.companyName,
    required this.role,
    required this.status,
    required this.dateApplied,
    this.notes,
  });
}

class UpdateJob extends JobEvent {
  final JobEntity job;
  UpdateJob(this.job);
}

class DeleteJob extends JobEvent {
  final String id;
  DeleteJob(this.id);
}
