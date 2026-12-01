import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:skill_bridge/core/base/results.dart';
import 'package:skill_bridge/features/contributor_management/data/models/collaborator_model.dart';

import '../../../../../core/base/safeCall.dart';
import '../contract/contributor_remote_datasource.dart';


@Injectable(as: ContributorRemoteDatasource)
class ContributorRemoteDatasourceImpl implements ContributorRemoteDatasource{

  final CollectionReference<ContributorModel> _contributorsCollection;

  ContributorRemoteDatasourceImpl(this._contributorsCollection);

  @override
  Future<Results<void>> setContributorDataInFirestore({required ContributorModel contributor}) {
    return safeCall(()async{
      var response = _contributorsCollection.doc();
      contributor.id = response.id;
      await response.set(contributor);
      return Success(message: "Data recorded successfully");

    });
  }

  @override
  Future<Results<bool>> checkIfUserExists({required String email}) {
    return safeCall(()async{
      var response = await _contributorsCollection.where('email', isEqualTo: email).get();
      if(response.docs.isNotEmpty)
        {
          return Success(data: true, message: "User exist");
        }
      else if(response.docs.isEmpty)
      {
        return Success(data: false, message: "User does not exist");
      }
        {
          return Failure(exception: Exception(), message: "Something went wrong");
        }
    });
  }

}