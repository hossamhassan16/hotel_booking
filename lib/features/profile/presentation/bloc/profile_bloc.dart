import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hotel_booking/features/profile/domain/entities/profile_entity.dart';
import 'package:hotel_booking/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:hotel_booking/features/profile/domain/usecases/update_profile_usecase.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUsecase getProfileUsecase;
  final UpdateProfileUsecase updateProfileUsecase;

  ProfileBloc({
    required this.getProfileUsecase,
    required this.updateProfileUsecase,
  }) : super(ProfileInitial()) {
    on<LoadProfileEvent>(_onLoadProfile);
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<RefreshProfileEvent>(_onRefreshProfile);
  }

  Future<void> _onLoadProfile(LoadProfileEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    final result = await getProfileUsecase(event.userId);
    result.fold(
      (failure) => emit(ProfileError(failure.toString())),
      (profile) => emit(ProfileLoaded(profile)),
    );
  }

  Future<void> _onUpdateProfile(UpdateProfileEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    final result = await updateProfileUsecase(event.profile);
    result.fold(
      (failure) => emit(ProfileError(failure.toString())),
      (_) => emit(ProfileUpdated()),
    );
  }

  Future<void> _onRefreshProfile(RefreshProfileEvent event, Emitter<ProfileState> emit) async {
    final result = await getProfileUsecase(event.userId);
    result.fold(
      (failure) => emit(ProfileError(failure.toString())),
      (profile) => emit(ProfileLoaded(profile)),
    );
  }
}
