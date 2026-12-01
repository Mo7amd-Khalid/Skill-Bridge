
import '../../../../../core/base/results.dart';

abstract class LocalDatasource {
  Future<Results<void>> saveDataInSharedPreferences(String key, dynamic value);
}