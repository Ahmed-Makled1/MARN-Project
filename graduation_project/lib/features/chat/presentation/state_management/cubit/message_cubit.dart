import 'package:MARN/features/chat/domain/repositories/message_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'message_state.dart';

class MessageCubit extends Cubit<MessageState> {
  final MessageRepo messageRepo;
  MessageCubit({required this.messageRepo}) : super(MessageInitial());
  
  Future<void> connect() async {
    emit(MessageLoading());
    var result = await messageRepo.connect();
    result.fold((failure) {
      emit(MessageFailure(errorMessage: failure.errorMessage));
    }, (_) {});
  }

  Future<void> sendMessage({
    required String receiverId,
    required String content,
  }) async {
    emit(MessageLoading());
    var result = await messageRepo.sendMessage(
      receiverId: receiverId,
      content: content,
    );
    if (result) {
      emit(MessageSentSuccess());
    } else {
      emit(MessageSentFailed());
    }
  }
}
