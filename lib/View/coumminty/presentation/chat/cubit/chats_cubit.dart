import 'package:bloc/bloc.dart';
import '../../../domain/repo/comunity_repo.dart';
import 'package:meta/meta.dart';

part 'chats_state.dart';

class ChatsCubit extends Cubit<ChatsState> {
  final CommunityRepository communityRepository;
  final String currentUserId;

  ChatsCubit(this.communityRepository, this.currentUserId)
      : super(ChatsInitial());
}
