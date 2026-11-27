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
    return Scaffold(
      appBar: AppBar(title: const Text("Cosmic Explorer - Mission Control")),
      body: ListView.builder(
        itemCount: PlanetCatalog.planets.length,
        itemBuilder: (context, index) {
          final planet = PlanetCatalog.planets[index];
          return ListTile(
            title: Text(planet.name),
            subtitle: Text(planet.type),
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PlanetDetail(planet: planet),
                ),
              );
              if (result != null) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result)));
              }
            },
          );
        },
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

class PlanetCatalog {
  static const List<Planet> planets = [
    Planet(name: "Mars", description: "The Red Planet", type: "Terrestrial"),
    Planet(
      name: "Venus",
      description: "Earth's scorching neighbor",
      type: "Terrestrial",
    ),
    Planet(
      name: "Jupiter",
      description: "The largest planet",
      type: "Gas giant",
    ),
    Planet(name: "Earth", description: "Our home planet", type: "Terrestrial"),
    Planet(
      name: "Neptune",
      description: "A distant ice giant",
      type: "Ice giant",
    ),
  ];
}

class Planet {
  final String name;
  final String description;
  final String type;

  const Planet({
    required this.name,
    required this.description,
    required this.type,
  });
}

class PlanetDetail extends StatelessWidget {
  final Planet planet;

  const PlanetDetail({required this.planet, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(planet.name)),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Type: ${planet.type}"),
            Text(planet.description),
            ElevatedButton(
              child: const Text("Confirm Visit"),
              onPressed: () {
                Navigator.pop(context, 'You visited ${planet.name}!');
              },
            ),
          ],
        ),
      ),
    );
  }
}
