import 'package:skill_bridge/core/base/results.dart';

import '../../../contributor_management/data/models/collaborator_model.dart';

abstract class ContributorRepo {
  Future<Results<void>> setContributorData(ContributorModel contributor);
}