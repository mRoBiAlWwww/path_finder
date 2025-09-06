import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_finder/presentation/widget_tree/bloc/navigation_state.dart';

class NavigationCubit extends Cubit<NavigationState> {
  NavigationCubit() : super(NavigationState(selectedIndex: 0));

  void selectTab(int index) {
    emit(NavigationState(selectedIndex: index));
  }
}
