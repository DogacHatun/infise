import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/utils/constants/colors.dart';

class CompletedPage extends StatelessWidget {
  const CompletedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Column(
        children: [
          const SizedBox(
            height: 200,
          ),
          const Icon(
            EvaIcons.checkmark_circle_outline,
            size: 50,
            color: AppColors.primarycolor1,
          ),
          const SizedBox(
            height: 40,
          ),
          Center(
            child: Text(
              "Raporunuz başarılı bir şekilde oluşturuldu!",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.secondary,
                  fontFamily: "logofont",
                  fontSize: 17),
            ),
          ),
          const SizedBox(
            height: 200,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              CupertinoButton(
                  onPressed: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                    
                  },
                  child: Container(
                    width: 100,
                    height: 50,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(13)),
                    child: const Icon(Icons.arrow_back),
                  )),
              CupertinoButton(
                  onPressed: () {},
                  child: Container(
                    width: 100,
                    height: 50,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(13)),
                    child: const Icon(OctIcons.hubot_16),
                  )),
            ],
          )
        ],
      ),
    );
  }
}
