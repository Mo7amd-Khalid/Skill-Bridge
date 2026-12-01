import 'package:skill_bridge/core/base/results.dart';

import '../../../../contributor_management/data/models/collaborator_model.dart';

abstract class ContributorRemoteDatasource {
  Future<Results<void>> setContributorDataInFirestore({required ContributorModel contributor});
  Future<Results<bool>> checkIfUserExists({required String email});
}