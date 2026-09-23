import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/mock/mock_tasks.dart';
import '../../../data/mock/mock_team_members.dart';
import '../../../data/models/dashboard_filters.dart';
import 'team_dashboard_state.dart';

class TeamDashboardCubit extends Cubit<TeamDashboardState> {
  TeamDashboardCubit()
    : super(TeamDashboardState(tasks: mockTasks, teamMembers: mockTeamMembers));

  void selectMember(String? memberId) {
    emit(state.copyWith(selectedMemberId: memberId));
  }

  void selectDuration(DashboardDuration duration) {
    emit(state.copyWith(selectedDuration: duration));
  }
}
