import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

void main() => runApp(FuelBossApp());

class FuelBossApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FuelBoss',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: TankDashboard(),
    );
  }
}

class TankDashboard extends StatefulWidget {
  @override
  _TankDashboardState createState() => _TankDashboardState();
}

class _TankDashboardState extends State<TankDashboard> {
  final DatabaseReference _tankRef =
      FirebaseDatabase.instance.ref('tanks/TANK_01');
  double litres = 0;
  double capacity = 20000;

  @override
  void initState() {
    super.initState();
    _tankRef.onValue.listen((event) {
      final data = event.snapshot.value as Map?;
      if (data != null) {
        setState(() {
          litres = (data['litres'] ?? 0).toDouble();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double percent = (litres / capacity).clamp(0, 1);
    bool alert = litres < 2000;

    return Scaffold(
      appBar: AppBar(title: Text('FuelBoss - Tank 01')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Live Tank Level',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text('${litres.toStringAsFixed(0)} Litres',
                style: TextStyle(fontSize: 32)),
            SizedBox(height: 10),
            LinearProgressIndicator(value: percent, minHeight: 20),
            SizedBox(height: 10),
            Text('${(percent * 100).toStringAsFixed(1)}% Full'),
            SizedBox(height: 20),
            if (alert)
              Container(
                padding: EdgeInsets.all(12),
                color: Colors.red[100],
                child: Text('⚠️ LOW FUEL ALERT: Possible theft or low stock!',
                    style: TextStyle(color: Colors.red)),
              ),
            SizedBox(height: 20),
            Text('Pump Sales: 10,000L\nSensor Drop: 10,200L\nDifference: 200L Flagged'),
          ],
        ),
      ),
    );
  }
}
