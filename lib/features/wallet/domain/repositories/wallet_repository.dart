import 'package:dartz/dartz.dart';
import 'package:hotel_booking/core/errors/failures.dart';
import 'package:hotel_booking/features/wallet/domain/entities/wallet_entity.dart';

abstract class WalletRepository {
  Future<Either<Failure, WalletEntity>> getWallet(String userId);
  Future<Either<Failure, void>> addFunds(String userId, double amount);
  Future<Either<Failure, void>> deductFunds(String userId, double amount, String description);
  Future<Either<Failure, List<TransactionEntity>>> getTransactionHistory(String userId);
}
