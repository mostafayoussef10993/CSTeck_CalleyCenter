// lib/features/calling_list/data/get_list_repository.dart
import 'dart:convert';
import 'package:flutterapitest/data/model/get_list_model.dart';
import 'package:http/http.dart' as http;

class GetListRepository {
  final String baseUrl =
      "https://mock-api.calleyacd.com/api/list/68626fb697757cb741f449b9";

  Future<GetListModel> fetchList() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return GetListModel.fromJson(data);
    } else {
      throw Exception("Failed to load data (${response.statusCode})");
    }
  }
}
