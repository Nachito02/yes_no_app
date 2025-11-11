import 'package:flutter/material.dart';
import 'package:yes_no_app/config/helpers/get_yes_no_answers.dart';
import 'package:yes_no_app/domain/entities/message.dart';

class ChatProvider extends ChangeNotifier {

    final ScrollController chatScrollController = ScrollController();
    final GetYesNoAnsers getYesNoAnsers = GetYesNoAnsers();

  List<Message> messagelist = [
    Message(text: 'Hola kpo', fromWho: FromWho.me),
    Message(text: 'Como estas', fromWho: FromWho.me),
  ];

  Future<void> sendMessage(String text) async{
    if (text.isEmpty) return;
  final newMessage =  Message(text:text, fromWho: FromWho.me);
  messagelist.add(newMessage);

  if(text.endsWith('?')) {
    await hisReplay();
  }

  notifyListeners();
  moveScrollToBottom();
  }


  Future<void> hisReplay() async {
    final hisMessage = await getYesNoAnsers.getAnswer();

    messagelist.add(hisMessage);
  }

  Future<void> moveScrollToBottom() async {

    await Future.delayed(const Duration(milliseconds: 100));
    
    chatScrollController.animateTo(chatScrollController.position.maxScrollExtent, duration:const Duration(milliseconds: 300), curve: Curves.easeOut);
  }
}