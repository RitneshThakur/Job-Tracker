import 'package:job_tracker/features/job%20_application/data/data_source/job_local_datasource.dart';
import 'package:job_tracker/features/job%20_application/data/model/job_model.dart';
import 'package:job_tracker/features/job%20_application/domain/entity/job_entity.dart';
import 'package:job_tracker/features/job%20_application/domain/repository/job_application_repository.dart';

class JobRepositoryImpl implements JobApplicationRepository {
  final JobLocalDatasource localDatasource;
  JobRepositoryImpl(this.localDatasource);
  final List<JobEntity> _jobs = [
    JobEntity(
      id: '1',
      companyName: 'Google',
      role: 'Flutter Developer',
      status: JobStatus.applied,
      dateApplied: DateTime.now().subtract(const Duration(days: 2)),
    ),
    JobEntity(
      id: '2',
      companyName: 'Amazon',
      role: 'Mobile Engineer',
      status: JobStatus.interview,
      dateApplied: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  @override
  Future<List<JobEntity>> getAllJobs() async {
    final jobModels = await localDatasource.getAllJobs();
    return jobModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> addJob(JobEntity job) async {
    await localDatasource.addJob(JobModel.fromEntity(job));
  }

  @override
  Future<void> deleteJob(String id) async {
    await localDatasource.deleteJob(id);
  }

  // @override
  // Future<void> addJob(JobApplication job) async {
  //   _jobs.add(job);
  // }

  // @override
  // Future<void> deleteJob(String id) async {
  //   _jobs.removeWhere((job) => job.id == id);
  // }

  // @override
  // Future<List<JobApplication>> getAllJobs() async {
  //   return _jobs;
  // }

  // @override
  // Future<void> updateJob(JobApplication job) async {
  //   final index = _jobs.indexWhere((j) => j.id == job.id);
  //   if (index != -1) _jobs[index] = job;
  // }
}
