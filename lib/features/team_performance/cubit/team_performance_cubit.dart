import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/mock/mock_tasks.dart';
import '../../../data/mock/mock_team_members.dart';
import '../../../data/models/dashboard_filters.dart';
import 'team_performance_state.dart';

class TeamPerformanceCubit extends Cubit<TeamPerformanceState> {
  TeamPerformanceCubit()
    : super(
        TeamPerformanceState(tasks: mockTasks, teamMembers: mockTeamMembers),
      );

  void selectDuration(DashboardDuration duration) {
    emit(state.copyWith(selectedDuration: duration));
  }
}
