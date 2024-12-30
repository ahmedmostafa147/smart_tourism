import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/chat_entity.dart';

abstract class CommunityRepository {
  Future<Either<Failure, ChatEntity>> createChat(ChatEntity chat);
}
