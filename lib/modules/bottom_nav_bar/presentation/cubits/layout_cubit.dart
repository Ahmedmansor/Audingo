import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:audingo/modules/bottom_nav_bar/presentation/cubits/layout_state.dart';

@injectable
class LayoutCubit extends Cubit<LayoutState> {
  LayoutCubit() : super(const LayoutState(selectedIndex: 0));

  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void changeScreen(int index) {
    if (_selectedIndex != index) {
      _selectedIndex = index;
      emit(state.copyWith(selectedIndex: _selectedIndex));
    }
  }

  void goToHome() {
    changeScreen(0);
  }

  void goToBookings() {
    changeScreen(1);
  }

  void goToProfile() {
    changeScreen(2);
  }

  void updateState({int? selectedIndex, bool? isBottomNavVisible}) {
    emit(state.copyWith(selectedIndex: _selectedIndex));
  }

  @override
  Future<void> close() {
    // Clean up resources before closing
    return super.close();
  }
}
