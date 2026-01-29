import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:job_tracker/core/hive_constant.dart';
import 'package:job_tracker/features/job%20_application/data/data_source/job_local_datasource.dart';
import 'package:job_tracker/features/job%20_application/data/model/job_model.dart';
import 'package:job_tracker/features/job%20_application/data/model/job_status_adapter.dart';
import 'package:job_tracker/features/job%20_application/data/respository/job_repository_impl.dart';
import 'package:job_tracker/features/job%20_application/presentation/view/home_view.dart';
import 'package:job_tracker/features/job%20_application/presentation/viewmodels/bloc/job_bloc.dart';
import 'package:job_tracker/features/job%20_application/presentation/viewmodels/bloc/job_event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1️⃣ Initialize Hive
  await Hive.initFlutter();

  // 2️⃣ Register adapters
Hive.registerAdapter(JobModelAdapter());
Hive.registerAdapter(JobStatusAdapter());

  // 3️⃣ Open boxes
  await Hive.openBox<JobModel>(HiveConstant.jobBox);

  // 4️⃣ Dependency wiring,
  final localDatasource = JobLocalDatasource();
  final repository = JobRepositoryImpl(localDatasource);

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => JobBloc(repository: repository)..add(LoadJobs()),
        child: const JobListView(),
      ),
    ),
  );
}
