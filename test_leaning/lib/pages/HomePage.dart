import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:test_leaning/configs/shared/app_data.dart';
import 'package:test_leaning/pages/GetXPage.dart';
import 'package:test_leaning/pages/features/Camara.dart';
import 'package:test_leaning/pages/features/GPSPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 50),
            Text(
              'วันนี้เรียนง่ายจัง',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            FilledButton(
              onPressed: () {
                UserProfile userProfile = UserProfile();
                userProfile.fullname = "admin";
                userProfile.idx = 123;
                context.read<AppData>().userProfile = userProfile;
                context.read<AppData>().userEmail = "passapol@gmail.com";
                Get.to(Getxpage());
              },
              child: Text("data"),
            ),
            FilledButton(
              onPressed: () {
                Get.to(Camara());
              },
              child: Text("open camera"),
            ),
            FilledButton(
              onPressed: () {
                Get.to(Gpspage());
              },
              child: Text("GPS Page"),
            ),
          ],
        ),
      ),
    );
  }
}
