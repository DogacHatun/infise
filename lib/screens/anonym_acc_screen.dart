import 'package:flutter/material.dart';
import 'package:infise_apps/utils/constants/colors.dart';

class CreateAccFirstPage extends StatelessWidget {
  const CreateAccFirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Column(children: [
        const SizedBox(
          height: 200,
        ),
        const Text(
          "Bu sayfaya girebilmek için öncelikle kayıt olmalısın.",
          style: TextStyle(
              color: Colors.white, fontFamily: "logofont", fontSize: 20),
        ),
        MaterialButton(
            color: AppColors.primarycolor1,
            onPressed: () {
              Navigator.of(context, rootNavigator: false).pop();
            },
            child: const Text("Geri"))
      ]),
    );
  }
}
