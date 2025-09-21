// lib/features/calling_list/data/calling_list_repository.dart
import '../../../../core/api_client.dart';

class CallingListRepository {
  final ApiClient apiClient;

  CallingListRepository(this.apiClient);

  // 🆕 استخدمنا اللينك كامل زي ما إنت مدّيه
  static const String _baseUrl =
      "https://mock-api.calleyacd.com/api/list?userId=68626f9497757cb741f449b0";

  Future<List<dynamic>> getLists() async {
    final response = await apiClient.get(_baseUrl);
    return response["data"] ?? [];
  }
}
