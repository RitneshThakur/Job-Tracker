import 'package:hive/hive.dart';
import 'package:job_tracker/core/hive_constant.dart';
import 'package:job_tracker/features/job%20_application/data/model/job_model.dart';

class JobLocalDatasource {
  Future<void> addJob(JobModel job) async {
    final box = await Hive.openBox<JobModel>(HiveConstant.jobBox);

    // Save job
    await box.put(job.id, job);
    print('Job added: ${job.companyName}');

    // Automatically print all jobs in the box
    printAllJobs(box);
  }

  // Internal helper to print all jobs
  void printAllJobs(Box<JobModel> box) {
    print('=== Current Jobs in Hive ===');
    if (box.isEmpty) {
      print('No jobs saved yet.');
      return;
    }
    for (var j in box.values) {
      print(
        'ID: ${j.id}, Company: ${j.companyName}, Role: ${j.role}, Status: ${j.status}, Date: ${j.dateApplied}, Notes: ${j.notes}',
      );
    }
    print('============================');
  }

  Future<List<JobModel>> getAllJobs() async {
    final box = await Hive.openBox<JobModel>(HiveConstant.jobBox);
    return box.values.toList();
  }

  Future<void> deleteJob(String id) async {
    final box = await Hive.openBox<JobModel>(HiveConstant.jobBox);
    await box.delete(id);
  }
}
  