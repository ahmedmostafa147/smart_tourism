import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/services/database_service.dart';
import '../../domain/entities/chat_entity.dart';
import '../../domain/repo/comunity_repo.dart';
import '../../../../core/error/failures.dart';

class CommunityRepositoryImpl implements CommunityRepository {
  final DatabaseService databaseService;
  final FirebaseFirestore firestore;

  CommunityRepositoryImpl(
    this.databaseService,
    this.firestore,
  );

  @override
  Future<Either<Failure, ChatEntity>> createChat(ChatEntity chat) {
    // TODO: implement createChat
    throw UnimplementedError();
  }
}
