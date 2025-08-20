part of 'wallet_bloc.dart';

abstract class WalletEvent extends Equatable {
  const WalletEvent();

  @override
  List<Object> get props => [];
}

class LoadWalletEvent extends WalletEvent {
  final String userId;

  const LoadWalletEvent(this.userId);

  @override
  List<Object> get props => [userId];
}

class AddFundsEvent extends WalletEvent {
  final String userId;
  final double amount;

  const AddFundsEvent({required this.userId, required this.amount});

  @override
  List<Object> get props => [userId, amount];
}

class RefreshWalletEvent extends WalletEvent {
  final String userId;

  const RefreshWalletEvent(this.userId);

  @override
  List<Object> get props => [userId];
}
