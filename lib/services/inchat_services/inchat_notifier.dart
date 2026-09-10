import 'dart:math';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:infise_apps/screens/inchat_screen/components/chat_bubble.dart';
import 'package:infise_apps/screens/inchat_screen/components/option_button.dart';
import 'package:infise_apps/services/inchat_services/inchat_dialog_bot.dart';

class ChatProvider extends ChangeNotifier {
  bool isProcessing = false;
  List<Widget> messageWidgets = [
    // ChatBubble(
    //             text: Text(
    //               "hi_how_can_i_help_you".tr(),
    //               style:const TextStyle(
    //                   color: CupertinoColors.white,
    //                   fontFamily: "logofont",
    //                   fontSize: 13),
    //             ),
    //             isresponse: false,
    //           ),
    //            Padding(
    //               padding: const EdgeInsets.all(8.0),
    //               child: Column(children: <Widget>[
    //                 OptionButton(
    //                   ontap: () =>

    //                      sendDialog(
    //                         "creating_a_portfolio",
    //                       ),

    //                   text: "creating_a_portfolio".tr(),
    //                   icon: Icons.pie_chart_outline,
    //                 ),
    //                 OptionButton(
    //                   ontap: () {
    //                       sendDialog(
    //                         "stock_technical_data",
    //                       );
    //                   },
    //                   text: "stock_technical_data".tr(),
    //                   icon: EvaIcons.bar_chart,
    //                 ),
    //                 OptionButton(
    //                   ontap: () {
    //                     sendDialog(
    //                         "financial_advice",
    //                       );
    //                   },
    //                   text: "financial_advice".tr(),
    //                   icon: Bootstrap.robot,
    //                 ),
  ];
  late String pageName;
  ChatProvider(String initialPageName) {
    pageName = initialPageName;
  }
  void setName(String a) {
    pageName = a;
    notifyListeners();
  }

  void addMessage(Widget message) {
    messageWidgets.add(message);
    notifyListeners();
  }

  void clearMessages() {
    messageWidgets.clear();
    notifyListeners();
  }

  void sendDialog(String message) {
    Random random = Random();
    int delay = random.nextInt(2) + 1;
    DelayedChatBubble delayw = DelayedChatBubble(
      delay: delay,
    );

    if (isProcessing) {
      return;
    }

    changeProcess();

    final DialogBot dialogBot = DialogBot();
    Map<String, dynamic> a = dialogBot.getResponseAndAnswers(message);
    String response = a['question'];
    Future.delayed(const Duration(milliseconds: 200), () {
      addMessage(ChatBubble(
        text: Text(
          message.tr(),
          style: const TextStyle(
            color: CupertinoColors.white,
            fontFamily: "logofont",
            fontSize: 13,
          ),
        ),
        isresponse: true,
      ));

      addMessage(delayw);
      Future.delayed(
        Duration(seconds: delay),
        () {
          addMessage(ChatBubble(
            text: Text(
              response.tr(),
              style: const TextStyle(
                color: CupertinoColors.white,
                fontFamily: "logofont",
                fontSize: 13,
              ),
            ),
            isresponse: false,
            delay: delay,
          ));
        },
      );

      Future.delayed(
        Duration(seconds: delay),
        () {
          List<Widget> ab = [];
          for (int i = 0; i < a['answer'].length; i++) {
            ab.add(OptionButton(
              delay: delay,
              text: a['answer'][i],
              icon: a['icon'][i],
              ontap: () {
                sendDialog(a['answer'][i]);
              },
            ));
          }
          addMessage(Padding(
            padding: const EdgeInsets.all(8),
            child: Column(children: ab),
          ));
        },
      );

      Future.delayed(
        const Duration(seconds: 1, milliseconds: 800),
        () {
          changeProcess();
        },
      );
    });

    Future.delayed(
      Duration(seconds: delay),
      () {
        removeLast(delayw);
      },
    );
    notifyListeners();
  }

  void changeProcess() {
    isProcessing = !isProcessing;
    notifyListeners();
  }

  void removeLast(Widget a) {
    messageWidgets.removeWhere((element) => element == a);
    notifyListeners();
  }
}

class InchatPageServices extends ChangeNotifier {
  ChatProvider _currentPage = ChatProvider('new_chat'.tr());
  final List<ChatProvider> _pageList = [];
  List<ChatProvider> get pageList => _pageList;
  ChatProvider get currentPage => _currentPage;

  List<Widget> pageWList = [];
  bool isPagesInitialized = false;
  void createPage() {
    ChatProvider newPage = ChatProvider('new_chat'.tr());
    _pageList.add(newPage);
    setPage(newPage);
  }

  void deleteChat() {
    if (_pageList.length > 1) {
      var a = _currentPage;
      _pageList.removeWhere((element) => element == a);
      setPage(_pageList[0]);
    } else {
      debugPrint('Tüm pageler silinemez!');
    }
    notifyListeners();
  }

  void setPage(ChatProvider newPage) {
    if (_currentPage == newPage) {
      debugPrint("Page aynı");
    }
    _currentPage = newPage;
    notifyListeners();
  }

  void initPages() {
    _pageList.add(_currentPage);
    isPagesInitialized = true;
  }
}
