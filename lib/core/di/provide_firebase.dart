
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:skill_bridge/core/const/firebase.dart';
import 'package:skill_bridge/features/contributor_management/data/models/collaborator_model.dart';

@module
abstract class ProvideFirebase {

  @lazySingleton
  FirebaseAuth firebaseAuth() => FirebaseAuth.instance;


  @lazySingleton
  FirebaseFirestore firebaseFirestore() => FirebaseFirestore.instance;


  CollectionReference<ContributorModel> contributorsCollection() => FirebaseFirestore.instance.collection(FirebaseConst.contributorCollection).withConverter(
      fromFirestore: ContributorModel.fromFirestore,
      toFirestore: (ContributorModel event,option) => event.toFirestore());
}