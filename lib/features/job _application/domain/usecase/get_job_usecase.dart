import 'package:job_tracker/features/job%20_application/domain/entity/job_entity.dart';
import 'package:job_tracker/features/job%20_application/domain/repository/job_application_repository.dart';



class GetJobsUseCase {
  final JobApplicationRepository repository;

  GetJobsUseCase(this.repository);

  Future<List<JobEntity>> call() async {
    return await repository.getAllJobs();
  }
}
