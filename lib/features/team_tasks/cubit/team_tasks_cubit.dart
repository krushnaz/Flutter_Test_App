import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/mock/mock_tasks.dart';
import 'team_tasks_state.dart';

class TeamTasksCubit extends Cubit<TeamTasksState> {
  TeamTasksCubit() : super(TeamTasksState(tasks: mockTasks));

  void selectTab(TeamTaskTab tab) {
    emit(state.copyWith(selectedTab: tab));
  }

  void selectSort(TaskSort sort) {
    emit(state.copyWith(selectedSort: sort));
  }

  void selectMember(String? memberId) {
    if (memberId == null) {
      emit(state.copyWith(clearMemberFilter: true));
      return;
    }

    emit(state.copyWith(selectedMemberId: memberId));
  }
}
