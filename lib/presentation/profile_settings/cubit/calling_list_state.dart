// lib/features/calling_list/logic/calling_list_state.dart
abstract class CallingListState {}

class CallingListInitial extends CallingListState {}

class CallingListLoading extends CallingListState {}

class CallingListLoaded extends CallingListState {
  final List<dynamic> lists;
  CallingListLoaded(this.lists);
}

class CallingListError extends CallingListState {
  final String message;
  CallingListError(this.message);
}
