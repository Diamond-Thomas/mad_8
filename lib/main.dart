import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GoRouter Routes = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => MissionControl()),
    GoRoute(path: '/docking-bay', builder: (context, state) => DockingBay()),
    GoRoute(
      path: '/planet/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        final planet = PlanetCatalog.planets[id];
        return PlanetDetail(planet: planet);
      },
    ),
  ],
);

void main() {
  runApp(const CosmicExplorerApp());
}

class CosmicExplorerApp extends StatelessWidget {
  const CosmicExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: Routes, title: 'Cosmic Explorer');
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
              final result = await context.push(
                '/planet/$index',
              );
              if (context.mounted && result != null) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(result.toString())));
              }
            },
          );
        },
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(child: Text("IEA Command Systems")),
            ListTile(
              title: const Text('Mission Control'),
              onTap: () {Navigator.pop(context); context.go('/');},
            ),
            ListTile(
              title: const Text('Docking Bay'),
              onTap: () {Navigator.pop(context); context.go('/docking-bay');},
            ),
          ],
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
            context.go('/');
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
