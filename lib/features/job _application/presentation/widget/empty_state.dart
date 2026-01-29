import 'package:flutter/material.dart';
import 'package:job_tracker/features/job%20_application/domain/entity/job_entity.dart';
import 'package:job_tracker/features/job%20_application/presentation/widget/build_stats_card.dart';
import 'package:job_tracker/features/job%20_application/presentation/widget/job_card.dart';

class JobEmptyState extends StatelessWidget {
  final JobStatus? filterStatus;
  final VoidCallback onAddJob;

  const JobEmptyState({
    super.key,
    required this.filterStatus,
    required this.onAddJob,
  });

  String _getStatusLabel(JobStatus status) {
    switch (status) {
      case JobStatus.applied:
        return 'Applied';
      case JobStatus.interview:
        return 'Interview';
      case JobStatus.rejected:
        return 'Rejected';
      case JobStatus.offer:
        return 'Offer';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.work_off_rounded,
              size: 64,
              color: Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            filterStatus == null
                ? 'No job applications yet'
                : 'No ${_getStatusLabel(filterStatus!).toLowerCase()} jobs',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            filterStatus == null
                ? 'Start tracking your job applications'
                : 'Switch tabs to see other jobs',
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 32),
          if (filterStatus == null)
            ElevatedButton.icon(
              onPressed: onAddJob,
              icon: const Icon(Icons.add),
              label: const Text('Add Your First Job'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ==================== 3. CONTENT VIEW COMPONENT (Stats + List) ====================
class JobContentView extends StatelessWidget {
  final JobStatus? filterStatus;
  final List<JobEntity> filteredJobs;
  final int appliedCount;
  final int interviewCount;
  final int rejectedCount;
  final int offerCount;
  final Function(JobEntity) onJobTap;

  const JobContentView({
    super.key,
    required this.filterStatus,
    required this.filteredJobs,
    required this.appliedCount,
    required this.interviewCount,
    required this.rejectedCount,
    required this.offerCount,
    required this.onJobTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Stats Grid - only show when viewing all jobs
        if (filterStatus == null) ...[
          Padding(
            padding: const EdgeInsets.all(16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 4,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.2,
              ),
              itemBuilder: (context, index) {
                switch (index) {
                  case 0:
                    return BuildStatsCard(
                      label: 'Applied',
                      count: appliedCount,
                      color: Colors.blue,
                      icon: Icons.send_rounded,
                    );
                  case 1:
                    return BuildStatsCard(
                      label: 'Interview',
                      count: interviewCount,
                      color: Colors.orange,
                      icon: Icons.people_rounded,
                    );
                  case 2:
                    return BuildStatsCard(
                      label: 'Rejected',
                      count: rejectedCount,
                      color: Colors.red,
                      icon: Icons.close_rounded,
                    );
                  case 3:
                    return BuildStatsCard(
                      label: 'Offers',
                      count: offerCount,
                      color: Colors.green,
                      icon: Icons.celebration_rounded,
                    );
                  default:
                    return const SizedBox();
                }
              },
            ),
          ),
          // Section Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Applications',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade800,
                  ),
                ),
                TextButton(onPressed: () {}, child: const Text('See All')),
              ],
            ),
          ),
        ],

        // Job List or Empty State
        Expanded(
          child: filteredJobs.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inbox,
                          size: 64,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          filterStatus == null
                              ? 'No jobs added yet.'
                              : 'No ${filterStatus?.name} jobs yet.',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: () {
                            // You might pass a callback from parent for adding jobs
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Add Job'),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  itemCount: filteredJobs.length,
                  itemBuilder: (context, index) {
                    final job = filteredJobs[index];
                    return JobCard(job: job, onTap: () => onJobTap(job));
                  },
                ),
        ),
      ],
    );
  }
}
