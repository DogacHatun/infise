import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/services/inrepo%20services/inrepo_services.dart';
import 'package:infise_apps/utils/constants/colors.dart';

class ProcessPage2 extends StatefulWidget {
  final InrepoPageListServices inrepoPageListServices;
  const ProcessPage2({
    super.key,
    required this.inrepoPageListServices,
  });
  @override
  State<ProcessPage2> createState() => _ProcessPage2State();
}

class _ProcessPage2State extends State<ProcessPage2> {
  // Update function
  @override
  void initState() {
    widget.inrepoPageListServices.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "2/6",
                  style: TextStyle(
                    fontSize: 20,
                    fontFamily: "logofont",
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              "choose_your_ranges".tr(),
              style: const TextStyle(
                fontSize: 22,
                fontFamily: "logofont",
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Divider(
              color: Theme.of(context).colorScheme.secondary,
              height: 1,
            ),
            Expanded(
              child: Column(
                children: [
                  const SizedBox(
                    height: 60,
                  ),
                  Text(
                    "choose_your_ranges".tr(),
                    style: const TextStyle(
                      fontSize: 20,
                      fontFamily: "logofont",
                    ),
                  ),
                  const SizedBox(
                    height: 70,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "low".tr(),
                        style: const TextStyle(
                          fontSize: 17,
                          fontFamily: "logofont",
                        ),
                      ),
                      const SizedBox(
                        width: 35,
                      ),
                      Text(
                        "choose_your_report_range".tr(),
                        style: const TextStyle(
                          fontSize: 20,
                          fontFamily: "logofont",
                        ),
                      ),
                      const SizedBox(
                        width: 35,
                      ),
                      Text(
                        "high".tr(),
                        style: const TextStyle(
                          fontSize: 17,
                          fontFamily: "logofont",
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 55,
                    width: 370,
                    child: Slider(
                      min: 0,
                      max: 10,
                      value: widget.inrepoPageListServices.choosenday,
                      onChanged: (value) {
                        widget.inrepoPageListServices.changeDay(value);
                      },
                      activeColor: Theme.of(context).colorScheme.primary,
                      thumbColor: AppColors.primarycolor1,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    '${widget.inrepoPageListServices.choosenday.toInt()}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontFamily: "logofont",
                    ),
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "low".tr(),
                        style: const TextStyle(
                          fontSize: 17,
                          fontFamily: "logofont",
                        ),
                      ),
                      const SizedBox(
                        width: 35,
                      ),
                      Text(
                        "choose_your_risk_range".tr(),
                        style: const TextStyle(
                          fontSize: 20,
                          fontFamily: "logofont",
                        ),
                      ),
                      const SizedBox(
                        width: 35,
                      ),
                      Text(
                        "high".tr(),
                        style: const TextStyle(
                          fontSize: 17,
                          fontFamily: "logofont",
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 50,
                    width: 370,
                    child: Slider(
                      min: 0,
                      max: 10,
                      value: widget.inrepoPageListServices.choosenrisk,
                      onChanged: (value2) {
                        widget.inrepoPageListServices.changeRisk(value2);
                      },
                      activeColor: Theme.of(context).colorScheme.primary,
                      thumbColor: AppColors.primarycolor1,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    '${widget.inrepoPageListServices.choosenrisk.toInt()}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontFamily: "logofont",
                    ),
                  ),
                  const SizedBox(
                    height: 130,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
