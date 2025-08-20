import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:hotel_booking/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_booking/auth/presentation/pages/login.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:hotel_booking/features/wallet/presentation/bloc/wallet_bloc.dart';
import 'package:hotel_booking/features/wallet/data/repositories/wallet_repository_impl.dart';
import 'package:hotel_booking/features/wallet/domain/usecases/get_wallet_usecase.dart';
import 'package:hotel_booking/features/wallet/domain/usecases/add_funds_usecase.dart';
import 'package:hotel_booking/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:hotel_booking/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:hotel_booking/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:hotel_booking/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:hotel_booking/features/hotel_booking/presentation/bloc/hotels_bloc.dart';
import 'package:hotel_booking/features/hotel_booking/data/repositories/hotel_repository_impl.dart';
import 'package:hotel_booking/features/hotel_booking/data/datasources/hotel_remote_data_source.dart';
import 'package:hotel_booking/features/hotel_booking/domain/usecases/get_owner_hotels.dart';
import 'package:hotel_booking/features/hotel_booking/domain/usecases/get_owner_stats.dart';
import 'package:hotel_booking/features/hotel_booking/domain/usecases/get_hotel_bookings.dart';
import 'package:hotel_booking/core/network/network_info.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  Stripe.publishableKey =
      'pk_test_51RdgOcBCJLT3Lwwbm6bgHn3FcSzKhVsxLW6MHq442TmdVSBmZNMoT43M9TA1Ga9RZcbBPYO3GTY41EyKYY54gQyf00kRUqLOq6'; // your test key
  runApp(const HotelBooking());
}

class HotelBooking extends StatelessWidget {
  const HotelBooking({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(),
        ),
        BlocProvider(
          create: (context) {
            final walletRepository = WalletRepositoryImpl(
              firestore: FirebaseFirestore.instance,
            );
            return WalletBloc(
              getWalletUsecase: GetWalletUsecase(walletRepository),
              addFundsUsecase: AddFundsUsecase(walletRepository),
            );
          },
        ),
        BlocProvider(
          create: (context) {
            final profileRepository = ProfileRepositoryImpl(
              firestore: FirebaseFirestore.instance,
              storage: FirebaseStorage.instance,
            );
            return ProfileBloc(
              getProfileUsecase: GetProfileUsecase(profileRepository),
              updateProfileUsecase: UpdateProfileUsecase(profileRepository),
            );
          },
        ),
        BlocProvider(
          create: (context) {
            final networkInfo = NetworkInfoImpl();
            final hotelRemoteDataSource = HotelRemoteDataSourceImpl(
              firestore: FirebaseFirestore.instance,
            );
            final hotelRepository = HotelRepositoryImpl(
              remoteDataSource: hotelRemoteDataSource,
              networkInfo: networkInfo,
            );
            return HotelsBloc(
              getOwnerHotels: GetOwnerHotels(hotelRepository),
              getOwnerStats: GetOwnerStats(hotelRepository),
              getHotelBookings: GetHotelBookings(hotelRepository),
            );
          },
        ),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginPage(),
      ),
    );
  }
}
