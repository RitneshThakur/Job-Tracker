import 'package:job_tracker/features/job%20_application/domain/repository/job_application_repository.dart';

class DeleteJobUsecase {
  final JobApplicationRepository repository;
  DeleteJobUsecase(this.repository);
  Future<void> call(String id) async {
    await repository.deleteJob(id);
  }
}
