import 'package:get_it/get_it.dart';
import 'package:infise_apps/services/firebase_services/fake_auth_service.dart';
import 'package:infise_apps/services/firebase_services/firebase_auth_service.dart';
import 'package:infise_apps/services/firebase_services/firestore_services/firestore_db_services.dart';
import 'package:infise_apps/services/firebase_services/user_repository.dart';
import 'package:infise_apps/services/inchat_services/inchat_notifier.dart';
import 'package:infise_apps/services/inrepo%20services/inrepo_services.dart';
import 'package:infise_apps/services/markets_services/fake_data_services.dart';
import 'package:infise_apps/services/markets_services/markets_data_services.dart';
import 'package:infise_apps/services/markets_services/markets_repository.dart';

final locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton(() => AuthServices());
  locator.registerLazySingleton(() => FakeAuthServices());
  locator.registerLazySingleton(() => UserRepository());
  locator.registerLazySingleton(() => InchatPageServices());
  locator.registerLazySingleton(() => FirestoreDBService());
  locator.registerLazySingleton(() => InrepoPageListServices());
  locator.registerLazySingleton(() => MarketsRepository());
  locator.registerLazySingleton(() => MarketsDataServices());
  locator.registerLazySingleton(() => FakeDataServices());
}
