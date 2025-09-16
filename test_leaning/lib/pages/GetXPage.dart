import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_rounded_date_picker/flutter_rounded_date_picker.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:test_leaning/configs/shared/app_data.dart';
import 'package:intl/intl.dart';

class Getxpage extends StatefulWidget {
  const Getxpage({super.key});

  @override
  State<Getxpage> createState() => _GetxpageState();
}

class _GetxpageState extends State<Getxpage> {
  String dateStr = "";
  @override
  Widget build(BuildContext context) {
    String email = context.read<AppData>().userEmail;
    return Scaffold(
      appBar: AppBar(title: Text("GetX")),
      body: Column(
        children: [
          Text(email, style: Get.textTheme.displayMedium),
          Text("test"),
          Text(email),
          FilledButton(
            onPressed: () async {
              var newDateTime = await showRoundedDatePicker(
                context: context,
                initialDate: DateTime.now(),
                locale: const Locale("th", "TH"),
                era: EraMode.BUDDHIST_YEAR,
              );
              setState(() {
                // dateStr = newDateTime.toString();
                dateStr = DateFormat(
                  'dd MMMM yyyy G',
                  'th_TH',
                ).format(newDateTime!);
              });
            },
            child: Text("Calendar"),
          ),
          Text(dateStr, style: Get.textTheme.headlineMedium),
        ],
      ),
    );
  }
}
