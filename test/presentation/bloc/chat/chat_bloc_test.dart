import 'package:flutter_test/flutter_test.dart';
import 'package:smriti/presentation/bloc/chat/chat_bloc.dart';

void main() {
  group('ChatBloc', () {
    test('initial state is ChatInitial', () {
      final chatBloc = ChatBloc();
      expect(chatBloc.state, isA<ChatInitial>());
      chatBloc.close();
    });

    test('event classes are properly defined', () {
      expect(const LoadChatHistory(), isA<LoadChatHistory>());
      expect(const SendMessage('test'), isA<SendMessage>());
      expect(const ClearChat(), isA<ClearChat>());
      expect(const ExportChat(), isA<ExportChat>());
    });

    test('state classes are properly defined', () {
      expect(ChatInitial(), isA<ChatInitial>());
      expect(const ChatLoaded([]), isA<ChatLoaded>());
      expect(const ChatLoading([]), isA<ChatLoading>());
      expect(const ChatExportReady('data'), isA<ChatExportReady>());
    });
  });
}
