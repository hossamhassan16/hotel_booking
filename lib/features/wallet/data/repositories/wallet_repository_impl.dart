import 'package:dartz/dartz.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hotel_booking/core/errors/failures.dart';
import 'package:hotel_booking/features/wallet/domain/entities/wallet_entity.dart';
import 'package:hotel_booking/features/wallet/domain/repositories/wallet_repository.dart';
import 'package:hotel_booking/features/wallet/data/models/wallet_model.dart';

class WalletRepositoryImpl implements WalletRepository {
  final FirebaseFirestore firestore;

  WalletRepositoryImpl({required this.firestore});

  @override
  Future<Either<Failure, WalletEntity>> getWallet(String userId) async {
    try {
      final walletDoc = await firestore.collection('wallets').doc(userId).get();
      
      if (!walletDoc.exists) {
        // Create a new wallet if it doesn't exist
        final newWallet = WalletModel(
          id: userId,
          userId: userId,
          balance: 0.0,
          transactions: const [],
          lastUpdated: DateTime.now(),
        );
        
        await firestore.collection('wallets').doc(userId).set(newWallet.toJson());
        return Right(newWallet);
      }
      
      final walletModel = WalletModel.fromJson(walletDoc.data()!);
      return Right(walletModel);
    } catch (e) {
      return Left(ServerFailure('Failed to get wallet: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> addFunds(String userId, double amount) async {
    try {
      final walletRef = firestore.collection('wallets').doc(userId);
      
      await firestore.runTransaction((transaction) async {
        final walletDoc = await transaction.get(walletRef);
        
        if (!walletDoc.exists) {
          // Create new wallet with the added funds
          final newWallet = WalletModel(
            id: userId,
            userId: userId,
            balance: amount,
            transactions: [
              TransactionModel(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                amount: amount,
                type: 'credit',
                description: 'Funds added to wallet',
                timestamp: DateTime.now(),
              ),
            ],
            lastUpdated: DateTime.now(),
          );
          transaction.set(walletRef, newWallet.toJson());
        } else {
          final walletData = walletDoc.data()!;
          final currentBalance = (walletData['balance'] as num).toDouble();
          final transactions = (walletData['transactions'] as List<dynamic>)
              .map((t) => TransactionModel.fromJson(t as Map<String, dynamic>))
              .toList();
          
          // Add new transaction
          transactions.insert(0, TransactionModel(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            amount: amount,
            type: 'credit',
            description: 'Funds added to wallet',
            timestamp: DateTime.now(),
          ));
          
          // Update wallet
          transaction.update(walletRef, {
            'balance': currentBalance + amount,
            'transactions': transactions.map((t) => t.toJson()).toList(),
          });
        }
      });
      
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to add funds: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deductFunds(String userId, double amount, String description) async {
    try {
      final walletRef = firestore.collection('wallets').doc(userId);
      
      await firestore.runTransaction((transaction) async {
        final walletDoc = await transaction.get(walletRef);
        
        if (!walletDoc.exists) {
          throw Exception('Wallet not found');
        }
        
        final walletData = walletDoc.data()!;
        final currentBalance = (walletData['balance'] as num).toDouble();
        
        if (currentBalance < amount) {
          throw Exception('Insufficient funds');
        }
        
        final transactions = (walletData['transactions'] as List<dynamic>)
            .map((t) => TransactionModel.fromJson(t as Map<String, dynamic>))
            .toList();
        
        // Add new transaction
        transactions.insert(0, TransactionModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          amount: amount,
          type: 'debit',
          description: description,
          timestamp: DateTime.now(),
        ));
        
        // Update wallet
        transaction.update(walletRef, {
          'balance': currentBalance - amount,
          'transactions': transactions.map((t) => t.toJson()).toList(),
        });
      });
      
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to deduct funds: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<TransactionEntity>>> getTransactionHistory(String userId) async {
    try {
      final walletDoc = await firestore.collection('wallets').doc(userId).get();
      
      if (!walletDoc.exists) {
        return const Right([]);
      }
      
      final walletData = walletDoc.data()!;
      final transactions = (walletData['transactions'] as List<dynamic>)
          .map((t) => TransactionModel.fromJson(t as Map<String, dynamic>))
          .toList();
      
      return Right(transactions);
    } catch (e) {
      return Left(ServerFailure('Failed to get transaction history: ${e.toString()}'));
    }
  }
}
