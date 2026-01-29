import 'package:hive/hive.dart';
import 'package:job_tracker/features/job%20_application/domain/entity/job_entity.dart' show JobStatus;

class JobStatusAdapter extends TypeAdapter<JobStatus> {
  @override
  final int typeId = 1;

  @override
  JobStatus read(BinaryReader reader) {
    return JobStatus.values[reader.readInt()];
  }

  @override
  void write(BinaryWriter writer, JobStatus obj) {
    writer.writeInt(obj.index);
  }
}
