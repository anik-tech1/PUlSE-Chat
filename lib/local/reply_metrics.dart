import 'package:hive/hive.dart';

class ReplyMetrics extends HiveObject {
  String contactId;
  int totalMessagesSent;
  int totalRepliesReceived;
  List<int> replyLatenciesMs;
  List<int> activeHourHistogram;
  DateTime? lastInteractionAt;
  DateTime updatedAt;

  ReplyMetrics({
    required this.contactId,
    this.totalMessagesSent = 0,
    this.totalRepliesReceived = 0,
    List<int>? replyLatenciesMs,
    List<int>? activeHourHistogram,
    this.lastInteractionAt,
    DateTime? updatedAt,
  })  : replyLatenciesMs = replyLatenciesMs ?? [],
        activeHourHistogram = activeHourHistogram ?? List.filled(24, 0),
        updatedAt = updatedAt ?? DateTime.now();

  double get responseRate {
    if (totalMessagesSent == 0) return 0.0;
    return totalRepliesReceived / totalMessagesSent;
  }

  void addMessageSent() {
    totalMessagesSent++;
    updatedAt = DateTime.now();
  }

  void addReply(int latencyMs) {
    totalRepliesReceived++;
    replyLatenciesMs.add(latencyMs);
    if (replyLatenciesMs.length > 50) {
      replyLatenciesMs.removeAt(0);
    }
    lastInteractionAt = DateTime.now();
    updatedAt = DateTime.now();
  }

  void recordActivity(int hour) {
    activeHourHistogram[hour]++;
    updatedAt = DateTime.now();
  }
}

class ReplyMetricsAdapter extends TypeAdapter<ReplyMetrics> {
  @override
  final int typeId = 1;

  @override
  ReplyMetrics read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (int i = 0; i < numOfFields; i++) {
      fields[reader.readByte()] = reader.read();
    }
    return ReplyMetrics(
      contactId: fields[0] as String,
      totalMessagesSent: fields[1] as int,
      totalRepliesReceived: fields[2] as int,
      replyLatenciesMs: (fields[3] as List).cast<int>(),
      activeHourHistogram: (fields[4] as List).cast<int>(),
      lastInteractionAt: fields[5] as DateTime?,
      updatedAt: fields[6] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, ReplyMetrics obj) {
    writer.writeByte(7);
    writer.writeByte(0);
    writer.write(obj.contactId);
    writer.writeByte(1);
    writer.write(obj.totalMessagesSent);
    writer.writeByte(2);
    writer.write(obj.totalRepliesReceived);
    writer.writeByte(3);
    writer.write(obj.replyLatenciesMs);
    writer.writeByte(4);
    writer.write(obj.activeHourHistogram);
    writer.writeByte(5);
    writer.write(obj.lastInteractionAt);
    writer.writeByte(6);
    writer.write(obj.updatedAt);
  }
}
