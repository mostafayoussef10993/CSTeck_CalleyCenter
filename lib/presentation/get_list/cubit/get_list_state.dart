// lib/features/calling_list/presentation/cubit/get_list_state.dart

import 'package:flutterapitest/data/model/get_list_model.dart';

abstract class GetListState {}

class GetListInitial extends GetListState {}

class GetListLoading extends GetListState {}

class GetListLoaded extends GetListState {
  final GetListModel listData;
  GetListLoaded(this.listData);
}

class GetListError extends GetListState {
  final String message;
  GetListError(this.message);
}
