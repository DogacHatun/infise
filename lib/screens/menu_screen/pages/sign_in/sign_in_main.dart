// ignore_for_file: library_private_types_in_public_api, prefer_typing_uninitialized_variables, body_might_complete_normally_nullable

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/menu_screen/pages/sign_in/sign_in_screen.dart';
import 'package:infise_apps/screens/signup_screen/signup_screen.dart';
import 'package:infise_apps/utils/constants/colors.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';
import 'package:provider/provider.dart';

class PageviewKeyboardServices extends ChangeNotifier {
  FocusNode tf1 = FocusNode();
  FocusNode tf2 = FocusNode();
  bool isVisible = true;

  changeBool() {
    isVisible = !isVisible;
    notifyListeners();
  }
}

class SignInMainPage extends StatefulWidget {
  const SignInMainPage({super.key});

  @override
  _SignInMainPageState createState() => _SignInMainPageState();
}

int _currentPageIndex = 0;
final PageController _pageController = PageController();

class _SignInMainPageState extends State<SignInMainPage> {
  late PageviewKeyboardServices a;

  @override
  void initState() {
    a = PageviewKeyboardServices();

    a.addListener(() {
      setState(() {});
    });

    super.initState();
  }

  @override
  void dispose() {
    a.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var usermodel = Provider.of<UserViewModel>(context, listen: false);

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: CupertinoButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Icon(
                Icons.arrow_back_ios_new,
                color: Theme.of(context).colorScheme.secondary,
              )),
        ),
        body: Stack(
          children: [
            PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                const SignInScreen(),
                SignUpPage(
                  isSignIn: false,
                  usermodel: usermodel,
                  ontap: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 550,
              bottom: 0,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Divider(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        _currentPageIndex == 1
                            ? "already_have_an_account".tr()
                            : "dont_have_an_account".tr(),
                        style: TextStyle(
                          fontFamily: "logofont",
                          fontSize: 20,
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                      CupertinoButton(
                          padding: const EdgeInsets.only(right: 5, left: 5),
                          onPressed: () {
                            if (_currentPageIndex == 1) {
                              _pageController.previousPage(
                                duration: const Duration(milliseconds: 200),
                                curve: Curves.easeInOut,
                              );
                              setState(() {
                                _currentPageIndex--;
                              });
                            } else {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 200),
                                curve: Curves.easeInOut,
                              );
                              setState(() {
                                _currentPageIndex++;
                              });
                            }
                          },
                          child: Text(
                            _currentPageIndex == 1 ? "signin".tr() : "signup".tr(),
                            style: const TextStyle(
                              fontFamily: "logofont",
                              fontSize: 20,
                              color: AppColors.primarycolor1,
                            ),
                          )),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ));
  }
}
