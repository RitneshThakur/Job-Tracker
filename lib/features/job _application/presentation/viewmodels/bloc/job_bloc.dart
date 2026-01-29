// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:job_tracker/features/job%20_application/domain/entity/job_entity.dart';
// import 'package:job_tracker/features/job%20_application/domain/repository/job_application_repository.dart';
// import 'job_event.dart';
// import 'job_state.dart';

// class JobBloc extends Bloc<JobEvent, JobState> {
//   final JobApplicationRepository repository;

//   JobBloc({required this.repository}) : super(JobInitial()) {
//     on<LoadJobs>((event, emit) async {
//       emit(JobLoading());
//       try {
//         final jobs = await repository.getAllJobs();
//         emit(JobLoaded(jobs));
//       } catch (e) {
//         emit(JobError(e.toString()));
//       }
//     },
//     on<AddJob>((event, emit) async {
//       final newJob = JobEntity(
//         id: event.id
//         companyName: event.companyName,
//         role: event.role,
//         status: event.status,
//         dateApplied: event.dateApplied,
//         notes: event.notes,
//       );
//       await repository.addJob(newJob);
//       add(LoadJobs());
//     }
//     );

//     // on<AddJob>((event, emit) async {
//     //   await repository.addJob(event.job);
//     //   add(LoadJobs());
//     // });

//     // on<UpdateJob>((event, emit) async {
//     //   await repository.updateJob(event.job);
//     //   add(LoadJobs());
//     // });

//     // on<DeleteJob>((event, emit) async {
//     //   await repository.deleteJob(event.id);
//     //   add(LoadJobs());
//     // });
//   }
// }
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:job_tracker/features/job%20_application/domain/entity/job_entity.dart';
import 'package:job_tracker/features/job%20_application/domain/repository/job_application_repository.dart';
import 'job_event.dart';
import 'job_state.dart';

class JobBloc extends Bloc<JobEvent, JobState> {
  final JobApplicationRepository repository;

  JobBloc({required this.repository}) : super(JobInitial()) {
    // -------------------------------
    // Load all jobs
    // -------------------------------
    on<LoadJobs>((event, emit) async {
      emit(JobLoading());
      try {
        final jobs = await repository.getAllJobs();
        emit(JobLoaded(jobs));
      } catch (e) {
        emit(JobError(e.toString()));
      }
    });

    // -------------------------------
    // Add a new job
    // -------------------------------
    on<AddJob>((event, emit) async {
      try {
        final newJob = JobEntity(
          id: event.id,
          companyName: event.companyName,
          role: event.role,
          status: event.status,
          dateApplied: event.dateApplied,
          notes: event.notes,
        );

        await repository.addJob(newJob);

        // Reload jobs after adding
        add(LoadJobs());
      } catch (e) {
        emit(JobError(e.toString()));
      }
    });
    on<DeleteJob>((event, emit) async {
      try {
        await repository.deleteJob(event.id);
        add(LoadJobs());
      } catch (e) {
        emit(JobError(e.toString()));
      }
    });

    // -------------------------------
    // Update a job (optional)
    // -------------------------------
    /*on<UpdateJob>((event, emit) async {
      try {
        await repository.updateJob(event.job);
        add(LoadJobs());
      } catch (e) {
        emit(JobError(e.toString()));
      }
    });

    // -------------------------------
    // Delete a job (optional)
    // -------------------------------
    on<DeleteJob>((event, emit) async {
      try {
        await repository.deleteJob(event.id);
        add(LoadJobs());
      } catch (e) {
        emit(JobError(e.toString()));
      }
    });
    */
  }
}
