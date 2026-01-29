class JobEntity {
  final String id;
  final String companyName;
  final String role;
  final JobStatus status;
  final DateTime dateApplied;
  final String? notes;

  JobEntity({
    required this.id,
    required this.companyName,
    required this.role,
    required this.status,
    required this.dateApplied,
    this.notes,
  });
}

enum JobStatus { applied, interview, rejected, offer }
