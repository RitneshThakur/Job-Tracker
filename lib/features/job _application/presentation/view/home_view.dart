import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:job_tracker/features/job%20_application/domain/entity/job_entity.dart';
import 'package:job_tracker/features/job%20_application/presentation/view/add_jobs.dart';
import 'package:job_tracker/features/job%20_application/presentation/view/job_details.dart';
import 'package:job_tracker/features/job%20_application/presentation/viewmodels/bloc/job_bloc.dart';
import 'package:job_tracker/features/job%20_application/presentation/viewmodels/bloc/job_event.dart';
import 'package:job_tracker/features/job%20_application/presentation/viewmodels/bloc/job_state.dart';
import 'package:job_tracker/features/job%20_application/presentation/widget/empty_state.dart';

class JobListView extends StatefulWidget {
  const JobListView({super.key});

  @override
  State<JobListView> createState() => _JobListViewState();
}

class _JobListViewState extends State<JobListView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  JobStatus? _filterStatus;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _filterStatus = _tabController.index == 0
            ? null
            : JobStatus.values[_tabController.index - 1];
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _showAddJobDialog(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (_) => BlocProvider.value(
        value: context.read<JobBloc>(),
        child: const AddJobs(),
      ),
    );

    // if (result != null && mounted) {
    //   final newJob = JobEntity(
    //     id: result['id'],
    //     companyName: result['companyName'],
    //     role: result['role'],
    //     status: result['status'],
    //     dateApplied: result['dateApplied'],
    //     notes: result['notes'],
    //   );
    // }
  }

  void _showJobDetails(BuildContext context, JobEntity job) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: context.read<JobBloc>(),
        child: JobDetails(job: job),
      ),
    );
  }

  List<JobEntity> _filterJobs(List<JobEntity> jobs) {
    if (_filterStatus == null) return jobs;
    return jobs.where((job) => job.status == _filterStatus).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: const Text(
                'Job Tracker Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.description),
              title: const Text('My CVS'),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.grey.shade50,
      appBar: JobListAppBar(tabController: _tabController),
      body: BlocListener<JobBloc, JobState>(
        listener: (context, state) {
          if (state is DeleteJob) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Job deleted')));
          }

          if (state is JobError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: BlocBuilder<JobBloc, JobState>(
          builder: (context, state) {
            if (state is JobLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is JobLoaded) {
              final filteredJobs = _filterJobs(state.jobs);

              final appliedCount = state.jobs
                  .where((j) => j.status == JobStatus.applied)
                  .length;
              final interviewCount = state.jobs
                  .where((j) => j.status == JobStatus.interview)
                  .length;
              final rejectedCount = state.jobs
                  .where((j) => j.status == JobStatus.rejected)
                  .length;
              final offerCount = state.jobs
                  .where((j) => j.status == JobStatus.offer)
                  .length;

              if (state.jobs.isEmpty) {
                return JobEmptyState(
                  filterStatus: _filterStatus,
                  onAddJob: () => _showAddJobDialog(context),
                );
              }

              return JobContentView(
                filterStatus: _filterStatus,
                filteredJobs: filteredJobs,
                appliedCount: appliedCount,
                interviewCount: interviewCount,
                rejectedCount: rejectedCount,
                offerCount: offerCount,
                onJobTap: (job) => _showJobDetails(context, job),
              );
            } else if (state is JobError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red.shade300,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Error: ${state.message}',
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddJobDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Job'),
        elevation: 4,
      ),
    );
  }
}

// ==================== 1. APP BAR COMPONENT ====================
class JobListAppBar extends StatelessWidget implements PreferredSizeWidget {
  final TabController tabController;

  const JobListAppBar({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Theme.of(context).primaryColor,
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Job Tracker',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: Colors.white,
            ),
          ),
          Text(
            'Track your application journey',
            style: TextStyle(fontSize: 12, color: Colors.white70),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: Colors.white),
          onPressed: () {},
        ),
      ],
      bottom: TabBar(
        controller: tabController,
        isScrollable: true,
        indicatorColor: Colors.white,
        indicatorWeight: 3,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white60,
        tabs: const [
          Tab(text: 'All'),
          Tab(text: 'Applied'),
          Tab(text: 'Interview'),
          Tab(text: 'Rejected'),
          Tab(text: 'Offer'),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 48);
}
