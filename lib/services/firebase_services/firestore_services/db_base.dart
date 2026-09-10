import 'package:infise_apps/utils/models/inrepo_value_model.dart';
import 'package:infise_apps/utils/models/user_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';

abstract class DBBase {
  Future<bool> saveUser(UserModel? user, String name, String surname,
      String telephone, DateTime createdAt);
  Future<UserModel?> readUser(String userID);
  Future<bool> addInrepoDataToDB(
      UserViewModel user, InRepoFinalData inRepoFinalData, String docId);
  Future<List<Map<String, dynamic>>?> getInrepoDatasToDB(String userID);
}
