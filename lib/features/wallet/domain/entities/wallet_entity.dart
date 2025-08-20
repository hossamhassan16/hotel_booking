import 'package:equatable/equatable.dart';

class WalletEntity extends Equatable {
  final String id;
  final String userId;
  final double balance;
  final List<TransactionEntity> transactions;
  final DateTime lastUpdated;

  const WalletEntity({
    required this.id,
    required this.userId,
    required this.balance,
    required this.transactions,
    required this.lastUpdated,
  });

  @override
  List<Object> get props => [id, userId, balance, transactions, lastUpdated];
}

class TransactionEntity extends Equatable {
  final String id;
  final String type; // 'credit', 'debit'
  final double amount;
  final String description;
  final DateTime timestamp;
  final String? hotelId;
  final String? bookingId;

  const TransactionEntity({
    required this.id,
    required this.type,
    required this.amount,
    required this.description,
    required this.timestamp,
    this.hotelId,
    this.bookingId,
  });

  @override
  List<Object?> get props => [id, type, amount, description, timestamp, hotelId, bookingId];
}
