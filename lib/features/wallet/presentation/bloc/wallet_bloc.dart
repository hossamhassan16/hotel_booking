import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hotel_booking/features/wallet/domain/entities/wallet_entity.dart';
import 'package:hotel_booking/features/wallet/domain/usecases/get_wallet_usecase.dart';
import 'package:hotel_booking/features/wallet/domain/usecases/add_funds_usecase.dart';

part 'wallet_event.dart';
part 'wallet_state.dart';

class WalletBloc extends Bloc<WalletEvent, WalletState> {
  final GetWalletUsecase getWalletUsecase;
  final AddFundsUsecase addFundsUsecase;

  WalletBloc({
    required this.getWalletUsecase,
    required this.addFundsUsecase,
  }) : super(WalletInitial()) {
    on<LoadWalletEvent>(_onLoadWallet);
    on<AddFundsEvent>(_onAddFunds);
    on<RefreshWalletEvent>(_onRefreshWallet);
  }

  Future<void> _onLoadWallet(LoadWalletEvent event, Emitter<WalletState> emit) async {
    emit(WalletLoading());
    final result = await getWalletUsecase(event.userId);
    result.fold(
      (failure) => emit(WalletError(failure.toString())),
      (wallet) => emit(WalletLoaded(wallet)),
    );
  }

  Future<void> _onAddFunds(AddFundsEvent event, Emitter<WalletState> emit) async {
    emit(WalletLoading());
    final result = await addFundsUsecase(AddFundsParams(
      userId: event.userId,
      amount: event.amount,
    ));
    result.fold(
      (failure) => emit(WalletError(failure.toString())),
      (_) => add(LoadWalletEvent(event.userId)),
    );
  }

  Future<void> _onRefreshWallet(RefreshWalletEvent event, Emitter<WalletState> emit) async {
    final result = await getWalletUsecase(event.userId);
    result.fold(
      (failure) => emit(WalletError(failure.toString())),
      (wallet) => emit(WalletLoaded(wallet)),
    );
  }
}
