import 'package:audingo/common/data_provider.dart';
import 'package:audingo/core/di/di.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_bloc.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_event.dart';
import 'package:audingo/modules/auth/presentation/cubits/reset_password/reset_password_cubit.dart';
import 'package:audingo/modules/bottom_nav_bar/presentation/cubits/layout_cubit.dart';
import 'package:audingo/modules/home/presentation/cubits/filtered_content_cubit.dart';
import 'package:audingo/modules/home/presentation/cubits/home_cubit.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/settings/presentation/cubit/settings_cubit.dart';
import 'package:audingo/modules/aj_hoge/presentation/cubits/aj_episodes_cubit.dart';
import 'package:audingo/modules/aj_hoge/presentation/cubits/aj_episode_details_cubit.dart';
import 'package:audingo/modules/theme/presentation/cubit/theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

List<SingleChildWidget> get providers => [
      ChangeNotifierProvider(create: (_) => DataProvider()),
      BlocProvider(
        create: (_) => getIt<AuthBloc>()..add(const AuthEvent.checkAuthStatus()),
      ),
      BlocProvider(create: (_) => getIt<ResetPasswordCubit>()),
      BlocProvider(create: (_) => getIt<LayoutCubit>()),
      BlocProvider(create: (_) => getIt<HomeCubit>()),
      BlocProvider(create: (_) => getIt<QuizCubit>()),
      BlocProvider(create: (_) => getIt<SettingsCubit>()),
      BlocProvider(create: (_) => getIt<ThemeCubit>()),
      BlocProvider(create: (_) => getIt<FilteredContentCubit>()),
      BlocProvider(create: (_) => getIt<AjEpisodesCubit>()),
      BlocProvider(create: (_) => getIt<AjEpisodeDetailsCubit>()),
    ];

