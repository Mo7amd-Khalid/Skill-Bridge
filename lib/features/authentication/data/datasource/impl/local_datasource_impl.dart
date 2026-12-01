import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:skill_bridge/features/authentication/data/datasource/contract/local_datasource.dart';

import '../../../../../core/base/results.dart';
import '../../../../../core/base/safeCall.dart';

@Injectable(as: LocalDatasource)
class LocalDatasourceImpl implements LocalDatasource{
  final SharedPreferences _sharedPreferences;
  LocalDatasourceImpl(this._sharedPreferences);
  @override
  Future<Results<void>> saveDataInSharedPreferences(
      String key,
      dynamic value,
      ) async {
    return safeCall(() async {
      if (value is String ||
          value is int ||
          value is bool ||
          value is double ||
          value is List<String>) {
        if (value is String) {
          await _sharedPreferences.setString(key, value);
        } else if (value is int) {
          await _sharedPreferences.setInt(key, value);
        } else if (value is bool) {
          await _sharedPreferences.setBool(key, value);
        } else if (value is double) {
          await _sharedPreferences.setDouble(key, value);
        } else if (value is List<String>) {
          await _sharedPreferences.setStringList(key, value);
        }
        return Success();
      } else {
        return Failure(
          exception: Exception(),
          message: "Invalid data type",
        );
      }
    });
  }
}