import 'package:flutter/material.dart';

void main() {
  runApp(const CosmicExplorerApp());
}

class CosmicExplorerApp extends StatelessWidget {
  const CosmicExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MissionControl());
  }
}

class MissionControl extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Cosmic Explorer - Mission Control")),
        body: Center(
          child: ElevatedButton(
            child: Text("Enter Docking Bay"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DockingBay()),
              );
            },
          ),
        ),
      ),
    );
  }
}

class DockingBay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Docking Bay Telemetry")),
      body: Center(
        child: ElevatedButton(
          child: Text("Return to Control"),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
