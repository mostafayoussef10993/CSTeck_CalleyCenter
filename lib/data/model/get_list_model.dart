// lib/features/calling_list/data/models/get_list_model.dart
class GetListModel {
  final String name;
  final int totalCalls;
  final int pending;
  final int done;
  final int schedule;

  GetListModel({
    required this.name,
    required this.totalCalls,
    required this.pending,
    required this.done,
    required this.schedule,
  });

  factory GetListModel.fromJson(Map<String, dynamic> json) {
    return GetListModel(
      name: json["name"] ?? "Unknown",
      totalCalls: json["totalCalls"] ?? 0,
      pending: json["pending"] ?? 0,
      done: json["done"] ?? 0,
      schedule: json["schedule"] ?? 0,
    );
  }
}
