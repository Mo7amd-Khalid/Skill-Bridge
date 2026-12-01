import 'package:injectable/injectable.dart';
import 'package:skill_bridge/core/base/results.dart';
import 'package:skill_bridge/features/contributor_management/data/models/collaborator_model.dart';

import '../../domain/repository/contributor_repo.dart';
import '../datasource/contract/contributor_remote_datasource.dart';


@Injectable(as: ContributorRepo)
class ContributorRepoImpl implements ContributorRepo{

  final ContributorRemoteDatasource _contributorRemoteDatasource;
  ContributorRepoImpl(this._contributorRemoteDatasource);

  @override
  Future<Results<void>> setContributorData(ContributorModel contributor) async{
    var response = await _contributorRemoteDatasource.setContributorDataInFirestore(contributor: contributor);
    switch (response) {
      case Success<void>():
        return Success(data: response.data, message: response.message);
      case Failure<void>():
        return Failure(exception: response.exception, message: response.message);
    }
  }
}