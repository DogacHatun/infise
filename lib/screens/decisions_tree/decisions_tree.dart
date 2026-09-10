// ignore_for_file: public_member_api_docs, sort_constructors_first, unnecessary_null_comparison
// ignore_for_file: await_only_futures
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/main_screen/main_screen.dart';
import 'package:infise_apps/screens/welcome_screen/welcome_screen.dart';
import 'package:infise_apps/utils/models/view%20model/markets_view_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';
import 'package:provider/provider.dart';

class DecisionsTree extends StatelessWidget {
  const DecisionsTree({super.key});

  @override
  Widget build(BuildContext context) {
    final usermodel = Provider.of<UserViewModel>(context);
    final marketsmodel = Provider.of<MarketsViewModel>(context);

    if (usermodel.state == ViewState.idle &&
        marketsmodel.state == MarketsViewState.idle) {
      if (usermodel.user == null) {
        return WelcomePage(
          userModel: usermodel,
        );
      } else {
        return MainPage(
          user: usermodel,
          marketsModel: marketsmodel,
        );
      }
    } else {
      return const Scaffold(
        body: Center(
          child: CupertinoActivityIndicator(),
        ),
      );
    }
  }
}
