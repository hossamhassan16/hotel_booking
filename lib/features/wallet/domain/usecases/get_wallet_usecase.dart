import 'package:dartz/dartz.dart';
import 'package:hotel_booking/core/errors/failures.dart';
import 'package:hotel_booking/core/usecases/usecase.dart';
import 'package:hotel_booking/features/wallet/domain/entities/wallet_entity.dart';
import 'package:hotel_booking/features/wallet/domain/repositories/wallet_repository.dart';

class GetWalletUsecase implements UseCase<WalletEntity, String> {
  final WalletRepository repository;

  GetWalletUsecase(this.repository);

  @override
  Future<Either<Failure, WalletEntity>> call(String userId) async {
    return await repository.getWallet(userId);
  }
}
