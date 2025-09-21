// lib/features/calling_list/presentation/cubit/get_list_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterapitest/data/repostories/get_list_repository.dart';
import 'get_list_state.dart';

class GetListCubit extends Cubit<GetListState> {
  final GetListRepository repository;

  GetListCubit(this.repository) : super(GetListInitial());

  Future<void> loadList() async {
    try {
      emit(GetListLoading());
      final listData = await repository.fetchList();
      emit(GetListLoaded(listData));
    } catch (e) {
      emit(GetListError(e.toString()));
    }
  }
}
