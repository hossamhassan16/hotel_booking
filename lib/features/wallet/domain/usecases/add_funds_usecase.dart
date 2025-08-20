import 'package:dartz/dartz.dart';
import 'package:hotel_booking/core/errors/failures.dart';
import 'package:hotel_booking/core/usecases/usecase.dart';
import 'package:hotel_booking/features/wallet/domain/repositories/wallet_repository.dart';

class AddFundsParams {
  final String userId;
  final double amount;

  AddFundsParams({required this.userId, required this.amount});
}

class AddFundsUsecase implements UseCase<void, AddFundsParams> {
  final WalletRepository repository;

  AddFundsUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(AddFundsParams params) async {
    return await repository.addFunds(params.userId, params.amount);
  }
}
