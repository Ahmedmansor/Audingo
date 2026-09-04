import 'dart:async';
import 'package:audingo/modules/auth/domain/entity/auth_user.dart';
import 'package:audingo/modules/auth/domain/repository/auth_repository.dart';
import 'package:audingo/modules/auth/domain/usecases/continue_as_guest_usecase.dart';
import 'package:audingo/modules/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:audingo/modules/auth/domain/usecases/onboarding_usecases.dart';
import 'package:audingo/modules/auth/domain/usecases/sign_in_usecase.dart';
import 'package:audingo/modules/auth/domain/usecases/sign_in_with_apple_usecase.dart';
import 'package:audingo/modules/auth/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:audingo/modules/auth/domain/usecases/sign_out_usecase.dart';
import 'package:audingo/modules/auth/domain/usecases/sign_up_usecase.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_event.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_state.dart';
import 'package:fimber/fimber.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignUpUsecase _signUpUsecase;
  final SignInUsecase _signInUsecase;
  final SignOutUsecase _signOutUsecase;
  final SignInWithGoogleUsecase _signInWithGoogleUsecase;
  final SignInWithAppleUsecase _signInWithAppleUsecase;
  final ContinueAsGuestUsecase _continueAsGuestUsecase;
  final GetCurrentUserUsecase _getCurrentUserUsecase;
  final CheckOnboardingStatusUsecase _checkOnboardingStatusUsecase;
  final AuthRepository _authRepository;

  StreamSubscription<AuthUser?>? _authStateSubscription;

  AuthBloc(
    this._signUpUsecase,
    this._signInUsecase,
    this._signOutUsecase,
    this._signInWithGoogleUsecase,
    this._signInWithAppleUsecase,
    this._continueAsGuestUsecase,
    this._getCurrentUserUsecase,
    this._checkOnboardingStatusUsecase,
    this._authRepository,
  ) : super(const AuthState.initial()) {
    on<AuthEvent>((event, emit) async {
      await event.map(
        checkAuthStatus: (_) => _onCheckAuthStatus(emit),
        signUpRequested: (e) =>
            _onSignUpRequested(e.email, e.password, e.fullName, emit),
        signInRequested: (e) => _onSignInRequested(e.email, e.password, emit),
        signOutRequested: (_) => _onSignOutRequested(emit),
        signInWithGoogleRequested: (_) => _onSignInWithGoogleRequested(emit),
        signInWithAppleRequested: (_) => _onSignInWithAppleRequested(emit),
        continueAsGuestRequested: (_) => _onContinueAsGuestRequested(emit),
        authStateChanged: (e) => _onAuthStateChanged(e.user, emit),
      );
    });

    _authStateSubscription = _authRepository.authStateChanges.listen((user) {
      add(AuthEvent.authStateChanged(user));
    });
  }

  Future<void> _onCheckAuthStatus(Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
    final result = await _getCurrentUserUsecase();

    await result.fold(
      (failure) async {
        emit(const AuthState.unauthenticated());
      },
      (user) async {
        if (user == null) {
          emit(const AuthState.unauthenticated());
        } else if (user.isGuest) {
          emit(const AuthState.guest());
        } else {
          final isCompleted =
              await _checkOnboardingStatusUsecase.isCompleted();
          emit(AuthState.authenticated(
            user: user,
            isOnboardingCompleted: isCompleted,
          ));
        }
      },
    );
  }

  Future<void> _onSignUpRequested(
    String email,
    String password,
    String? fullName,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading('Creating account...'));
    final result = await _signUpUsecase(
      email: email,
      password: password,
      fullName: fullName,
    );


    result.fold(
      (failure) {
        Fimber.e('Sign up failed: ${failure.message}');
        emit(AuthState.error(message: failure.message));
      },
      (user) {
        Fimber.i('Sign up successful for: ${user.email}');
        emit(AuthState.signUpSuccess(user: user));
        emit(AuthState.authenticated(
          user: user,
          isNewUser: true,
          isOnboardingCompleted: false,
        ));
      },
    );
  }

  Future<void> _onSignInRequested(
    String email,
    String password,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading('Signing in...'));
    final result = await _signInUsecase(
      email: email,
      password: password,
    );


    await result.fold(
      (failure) async {
        Fimber.e('Sign in failed: ${failure.message}');
        emit(AuthState.error(message: failure.message));
      },
      (user) async {
        Fimber.i('Sign in successful for: ${user.email}');
        final isCompleted =
            await _checkOnboardingStatusUsecase.isCompleted();
        emit(AuthState.authenticated(
          user: user,
          isNewUser: false,
          isOnboardingCompleted: isCompleted,
        ));
      },
    );
  }

  Future<void> _onSignOutRequested(Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
    final result = await _signOutUsecase();

    result.fold(
      (failure) => emit(AuthState.error(message: failure.message)),
      (_) => emit(const AuthState.unauthenticated()),
    );
  }

  Future<void> _onSignInWithGoogleRequested(Emitter<AuthState> emit) async {
    emit(const AuthState.loading('Connecting to Google...'));
    final result = await _signInWithGoogleUsecase();

    await result.fold(
      (failure) async {
        emit(AuthState.error(message: failure.message));
      },
      (user) async {
        final isCompleted =
            await _checkOnboardingStatusUsecase.isCompleted();
        emit(AuthState.authenticated(
          user: user,
          isOnboardingCompleted: isCompleted,
        ));
      },
    );
  }

  Future<void> _onSignInWithAppleRequested(Emitter<AuthState> emit) async {
    emit(const AuthState.loading('Connecting to Apple...'));
    final result = await _signInWithAppleUsecase();

    await result.fold(
      (failure) async {
        emit(AuthState.error(message: failure.message));
      },
      (user) async {
        final isCompleted =
            await _checkOnboardingStatusUsecase.isCompleted();
        emit(AuthState.authenticated(
          user: user,
          isOnboardingCompleted: isCompleted,
        ));
      },
    );
  }

  Future<void> _onContinueAsGuestRequested(Emitter<AuthState> emit) async {
    final result = await _continueAsGuestUsecase();
    result.fold(
      (failure) => emit(AuthState.error(message: failure.message)),
      (_) => emit(const AuthState.guest()),
    );
  }

  Future<void> _onAuthStateChanged(
    AuthUser? user,
    Emitter<AuthState> emit,
  ) async {
    if (user == null) {
      emit(const AuthState.unauthenticated());
    } else if (user.isGuest) {
      emit(const AuthState.guest());
    } else {
      final isCompleted = await _checkOnboardingStatusUsecase.isCompleted();
      emit(AuthState.authenticated(
        user: user,
        isOnboardingCompleted: isCompleted,
      ));
    }
  }


  @override
  Future<void> close() {
    _authStateSubscription?.cancel();
    return super.close();
  }
}
