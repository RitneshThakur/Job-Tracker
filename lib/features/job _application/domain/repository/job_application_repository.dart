import 'package:job_tracker/features/job%20_application/domain/entity/job_entity.dart';

abstract class JobApplicationRepository {
  Future<List<JobEntity>> getAllJobs();
  Future<void> addJob(JobEntity job);
  Future<void> deleteJob(String id);
}
