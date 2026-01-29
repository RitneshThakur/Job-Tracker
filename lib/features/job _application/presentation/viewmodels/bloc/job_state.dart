import 'package:job_tracker/features/job%20_application/domain/entity/job_entity.dart';


abstract class JobState {}

class JobInitial extends JobState {}

class JobLoading extends JobState {}

class JobLoaded extends JobState {
  final List<JobEntity> jobs;
  JobLoaded(this.jobs);
}

class JobError extends JobState {
  final String message;
  JobError(this.message);
}
