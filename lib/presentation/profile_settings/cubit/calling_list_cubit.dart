// lib/features/calling_list/logic/calling_list_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterapitest/data/repostories/calling_list_repository.dart';
import 'calling_list_state.dart';

class CallingListCubit extends Cubit<CallingListState> {
  final CallingListRepository repository;

  CallingListCubit(this.repository) : super(CallingListInitial());

  Future<void> fetchLists() async {
    try {
      emit(CallingListLoading());
      final lists = await repository.getLists();
      emit(CallingListLoaded(lists));
    } catch (e) {
      emit(CallingListError(e.toString()));
    }
  }
}
