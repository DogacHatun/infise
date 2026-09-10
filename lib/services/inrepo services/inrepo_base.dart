import 'package:infise_apps/utils/models/inrepo_value_model.dart';

abstract class InrepoBase {
  void addData(String description);
  void remove();
  void clear();
  void changedata(String yeniVeri);
  void addDataToProvider(
    List<InRepoData> data,
  );
  void remove2(String description);
}
