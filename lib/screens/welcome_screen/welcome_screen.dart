// ignore_for_file: public_member_api_docs, sort_constructors_first, must_be_immutable, use_build_context_synchronously, prefer_if_null_operators

import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/signup_screen/signup_screen.dart';
import 'package:infise_apps/utils/widgets/sign_button.dart';
import 'package:infise_apps/utils/widgets/sign_textfield.dart';
import 'package:provider/provider.dart';
import 'package:infise_apps/screens/main_screen/main_screen.dart';
import 'package:infise_apps/services/exceptions.dart';
import 'package:infise_apps/services/firebase_services/firebase_auth_service.dart';
import 'package:infise_apps/utils/models/user_model.dart';
import 'package:infise_apps/utils/models/view%20model/markets_view_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';
import 'package:infise_apps/utils/widgets/exception_dialog.dart';

import '../../utils/widgets/orcontinuew.dart';

class WelcomePage extends StatefulWidget {
  final UserViewModel userModel;
  const WelcomePage({
    super.key,
    required this.userModel,
  });
  void showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const Center(
          child: CupertinoActivityIndicator(),
        );
      },
      barrierDismissible: false, // Kullanıcının dışarı tıklamasını engeller.
    );
  }

  Future _misafirGirisi(context, Function ontap) async {
    try {
      showLoadingDialog(context);

      UserModel? user = await userModel.signInAnonymously();
      debugPrint("oturum açıldı ${user!.userID}");
      Navigator.of(context).pop();
      ontap();
    } on FirebaseAuthException catch (e) {
      Navigator.of(context).pop();
      debugPrint(e.code);
      showDialog(
        context: context,
        builder: (context) {
          return ExceptionDialog(
            errorText: Hatalar.goster(e.code),
            title: "login_error".tr(),
          );
        },
      );
    } catch (e) {
      Navigator.of(context).pop();
      debugPrint(e.toString());
      showDialog(
        context: context,
        builder: (context) {
          return ExceptionDialog(
            errorText: Hatalar.goster(e.toString()),
            title: "login_error".tr(),
          );
        },
      );
    }
  }

/*
  void _facebookIleGiris(context) async {
    debugPrint("Google ile giriş fonksiyonu çağrıldı.");
    final usermodel = Provider.of<UserViewModel>(context, listen: false);
    UserModel? user = await usermodel.signInWithFaceBook();
    if (user != null) {
      debugPrint("Oturum açıldı: ${user.userID}");
    } else {
      debugPrint("Google ile giriş başarısız.");
    }
  }
*/
  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  AuthServices authServices = AuthServices();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  void showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const Center(
          child: CupertinoActivityIndicator(),
        );
      },
      barrierDismissible: false, // Kullanıcının dışarı tıklamasını engeller.
    );
  }

  Future<void> girisYap(String email, String password) async {
    final marketsmodel = Provider.of<MarketsViewModel>(context, listen: false);
    try {
      showLoadingDialog(context);

      UserModel? girisyapanuser =
          await widget.userModel.signInWithEmailAndPassword(email, password);

      if (girisyapanuser != null) {
        debugPrint('Oturum açan user id ${girisyapanuser.userID}');
        Navigator.of(context).pop();
        Navigator.pushReplacement(
          context,
          CupertinoPageRoute(
            builder: (context) {
              return MainPage(
                marketsModel: marketsmodel,
                user: widget.userModel,
              );
            },
          ),
        );
      } else {
        setState(() {});
      }
    } on FirebaseAuthException catch (e) {
      Navigator.of(context).pop();
      debugPrint(e.code);
      showDialog(
        context: context,
        builder: (context) {
          return ExceptionDialog(
            errorText: Hatalar.goster(e.code),
            title: "login_error".tr(),
          );
        },
      );
    } catch (e) {
      Navigator.of(context).pop();
      debugPrint(e.toString());
      showDialog(
        context: context,
        builder: (context) {
          return ExceptionDialog(
            errorText: Hatalar.goster(e.toString()),
            title: "login_error".tr(),
          );
        },
      );
    }
  }

  void googleIleGiris(context) async {
    try {
      debugPrint("Google ile giriş fonksiyonu çağrıldı.");
      final usermodel = Provider.of<UserViewModel>(context, listen: false);
      UserModel? user = await usermodel.signInWithGoogle();
      if (user != null) {
        debugPrint("Oturum açıldı: ${user.userID}");
      } else {
        debugPrint("Google ile giriş başarısız.");
      }
    } catch (e) {
      showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title:  Text("user_creation_error".tr()),
              content: Text(Hatalar.goster(e.toString())),
              actions: [TextButton(onPressed: () {}, child: Text("okay".tr()))],
            );
          });
    }
  }

  @override
  Widget build(BuildContext context) {
    final marketsmodel = Provider.of<MarketsViewModel>(context);

    final usermodel = Provider.of<UserViewModel>(context);

    return Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Theme.of(context).colorScheme.background,
        body: SingleChildScrollView(
            child: Column(children: [
          const SizedBox(
            height: 60,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 35.0),
              child: Text(
                "welcometext".tr(),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.secondary,
                  fontFamily: "logofont",
                  fontSize: 50,
                ),
              ),
            ),
          ),
          Column(mainAxisAlignment: MainAxisAlignment.start, children: [
            SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 60,
                    ),
                    SignUpTextField(
                      errorText: usermodel.emailHata != null
                          ? usermodel.emailHata
                          : null,
                      controller: emailcontroller,
                      icon: EvaIcons.email_outline,
                      hintText: "gmail".tr(),
                      obscuretext: false,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    SignUpTextField(
                      errorText: usermodel.passHata != null
                          ? usermodel.passHata
                          : null,
                      controller: passwordcontroller,
                      hintText: "password".tr(),
                      icon: EvaIcons.lock_outline,
                      obscuretext: true,
                      showObscureToggle: true,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Align(
                          alignment: Alignment.centerRight,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 11, left: 10),
                            child: CupertinoButton(
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  CupertinoPageRoute(
                                    builder: (context) {
                                      return SignUpPage(
                                        ontap: () {
                                          Navigator.pushReplacement(
                                            context,
                                            CupertinoPageRoute(
                                              builder: (context) {
                                                return WelcomePage(
                                                    userModel:
                                                        widget.userModel);
                                              },
                                            ),
                                          );
                                        },
                                        usermodel: usermodel,
                                      );
                                    },
                                  ),
                                );
                              },
                              child: Text(
                                "create_an_acc".tr(),
                                style: TextStyle(
                                  fontFamily: "logofont",
                                  fontSize: 15,
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 11, right: 10),
                            child: CupertinoButton(
                              onPressed: () {},
                              child: Text(
                                "i_forgot_my_pass".tr(),
                                style: TextStyle(
                                  fontFamily: "logofont",
                                  fontSize: 15,
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    SignButton(
                        text: "login".tr(),
                        onTap: () async {
                          await girisYap(
                              emailcontroller.text, passwordcontroller.text);
                        }),
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      "or".tr(),
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontFamily: "logofont",
                          fontSize: 18),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Platform.isAndroid
                            ? OrContinueW(
                                ontap: () {},
                                icon: const Icon(Bootstrap.facebook),
                                text: "Facebook",
                                heroTag: "facebook1",
                              )
                            : OrContinueW(
                                ontap: () {
                                  // Apple butonu tıklama işlemleri
                                },
                                icon: const Icon(Bootstrap.apple),
                                text: "Apple",
                                heroTag: "apple1",
                              ),
                        OrContinueW(
                          ontap: () => googleIleGiris(context),
                          icon: const Icon(EvaIcons.google),
                          text: "Google",
                          heroTag: "google1",
                        ),
                      ],
                    ),
                  ],
                ))
          ]),
          const SizedBox(
            height: 50,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 20),
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () async {
                  await widget._misafirGirisi(context, () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (context) {
                          return MainPage(
                            user: usermodel,
                            marketsModel: marketsmodel,
                          );
                        },
                      ),
                    );
                  });
                },
                color: Theme.of(context).colorScheme.secondary,
                child: SizedBox(
                  width: 100,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(EvaIcons.arrow_circle_right_outline),
                      Text(
                        "skip".tr(),
                        style: const TextStyle(fontFamily: "logofont"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ])));
  }
}
