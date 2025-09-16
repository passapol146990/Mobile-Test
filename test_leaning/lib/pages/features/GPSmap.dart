import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class GPSmap extends StatefulWidget {
  const GPSmap({super.key});

  @override
  State<GPSmap> createState() => _GPSmapState();
}

class _GPSmapState extends State<GPSmap> {
  final LatLng _center = const LatLng(13.7563, 100.5018);
  final LatLng _center1 = const LatLng(13.8563, 100.5018);
  final double _initialZoom = 12.0;

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: _center1, // กำหนดจุดศูนย์กลางของแผนที่
        initialZoom: _initialZoom, // กำหนดระดับการซูมเริ่มต้น
      ),
      children: [
        // ดึงข้อมูลจาก openstreetmap
        TileLayer(
          urlTemplate:
              'https://tile.openstreetmap.org/{z}/{x}/{y}.png', // URL ของ Tile Server
          userAgentPackageName: 'com.example.test_leaning',
        ),
        // MarkerLayer สำหรับแสดงหมุดบนแผนที่
        MarkerLayer(
          markers: [
            Marker(
              point: _center,
              width: 40,
              height: 40,
              child: const Icon(Icons.location_on, color: Colors.red, size: 40),
              // alignment: Alignment.center, // ตำแหน่งของ Anchor ของหมุด
            ),
            Marker(
              point: _center1,
              width: 40,
              height: 40,
              child: const Icon(Icons.location_on, color: Colors.red, size: 40),
              // alignment: Alignment.center, // ตำแหน่งของ Anchor ของหมุด
            ),
            // สามารถเพิ่ม Marker อื่นๆ ได้อีก
          ],
        ),
        // ต้องใส่ตามนโยบายของ OpenStreetMap
        RichAttributionWidget(
          attributions: [
            TextSourceAttribution(
              'OpenStreetMap contributors',
              onTap: () async {
                // เมื่อกด จะพาไปหน้าเว็บแสดงผู้สนับสนุน OSM
                // ต้อง import 'package:url_launcher/url_launcher.dart';
                // และเรียกใช้ launchUrl
                // ตัวอย่าง: await launchUrl(Uri.parse('https://openstreetmap.org/copyright'));
              },
            ),
          ],
        ),
      ],
    );
  }
}
