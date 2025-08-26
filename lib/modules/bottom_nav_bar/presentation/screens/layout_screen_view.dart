import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audingo/modules/bottom_nav_bar/presentation/cubits/layout_cubit.dart';
import 'package:audingo/modules/bottom_nav_bar/presentation/cubits/layout_state.dart';
import 'package:audingo/modules/bottom_nav_bar/presentation/widgets/custom_bottom_nav_bar.dart';

class LayoutScreenView extends StatefulWidget {
  const LayoutScreenView({super.key});

  @override
  State<LayoutScreenView> createState() => _LayoutScreenViewState();
}

class _LayoutScreenViewState extends State<LayoutScreenView>
    with AutomaticKeepAliveClientMixin {
  final List<Widget> _screens = const [
    _HomeStub(),
    _ProfileStub(),
  ];

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin

    return BlocBuilder<LayoutCubit, LayoutState>(
      buildWhen: (previous, current) =>
          previous.selectedIndex != current.selectedIndex,
      builder: (context, layoutState) => _buildBody(layoutState),
    );
  }

  Widget _buildBody(LayoutState layoutState) {
    return Stack(
      children: [
        SizedBox.expand(
          child: IndexedStack(
            index: layoutState.selectedIndex,
            children: _screens,
          ),
        ),
        CustomBottomNavBar(
          layoutState: layoutState,
          onHomePressed: () => _onNavItemPressed(0),
          onProfilePressed: () => _onNavItemPressed(1),
        ),
      ],
    );
  }

  void _onNavItemPressed(int index) {
    final layoutCubit = context.read<LayoutCubit>();
    if (!layoutCubit.isClosed) {
      layoutCubit.changeScreen(index);
    }
  }
}

class _HomeStub extends StatelessWidget {
  const _HomeStub();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Home')),
    );
  }
}

class _ProfileStub extends StatelessWidget {
  const _ProfileStub();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Profile')),
    );
  }
}
