import 'package:flutter/material.dart';
import 'package:proximity_sensor/proximity_sensor.dart';
import 'dart:async';

void main() {
  runApp(const ProximityApp());
}

class ProximityApp extends StatelessWidget {
  const ProximityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Proximity Sensor App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ProximityScreen(),
    );
  }
}

class ProximityScreen extends StatefulWidget {
  const ProximityScreen({super.key});

  @override
  State<ProximityScreen> createState() => _ProximityScreenState();
}

class _ProximityScreenState extends State<ProximityScreen> {
  bool _isNear = false;
  late StreamSubscription<int> _proximitySubscription;

  @override
  void initState() {
    super.initState();
    _listenToProximitySensor();
  }

  // Set up the listener for the proximity sensor
  void _listenToProximitySensor() {
    _proximitySubscription = ProximitySensor.events.listen((int event) {
      // السطر اللي تحت ده هو "النصيحة"
      print("قيمة الحساس الحالية هي: $event");

      setState(() {
        _isNear = (event > 0);
      });
    });
  }

  @override
  void dispose() {
    // Always cancel the subscription when the widget is disposed to prevent memory leaks
    _proximitySubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Proximity Detector'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // The Circle
            AnimatedContainer(
              duration: const Duration(milliseconds: 300), // Smooth color transition
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                  color: _isNear ? Colors.red : Colors.green,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    )
                  ]
              ),
            ),
            const SizedBox(height: 40),
            // Helpful text to show the current state
            Text(
              _isNear ? 'Object is NEAR!' : 'All clear (Far)',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: _isNear ? Colors.red : Colors.green,
              ),
            ),
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Note: Standard phone sensors trigger at ~3-5cm, not 20cm.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            )
          ],
        ),
      ),
    );
  }
}