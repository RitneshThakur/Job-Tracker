import 'package:hive/hive.dart';
import '../../domain/entity/job_entity.dart';

part 'job_model.g.dart';

@HiveType(typeId: 0)
class JobModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String companyName;

  @HiveField(2)
  final String role;

  @HiveField(3)
  final JobStatus status;

  @HiveField(4)
  final DateTime dateApplied;

  @HiveField(5)
  final String? notes;

  JobModel({
    required this.id,
    required this.companyName,
    required this.role,
    required this.status,
    required this.dateApplied,
    this.notes,
  });

  /// Model → Entity
  JobEntity toEntity() => JobEntity(
        id: id,
        companyName: companyName,
        role: role,
        status: status,
        dateApplied: dateApplied,
        notes: notes,
      );

  /// Entity → Model
  factory JobModel.fromEntity(JobEntity entity) => JobModel(
        id: entity.id,
        companyName: entity.companyName,
        role: entity.role,
        status: entity.status,
        dateApplied: entity.dateApplied,
        notes: entity.notes,
      );
}
