import 'package:flutter/material.dart';
import 'package:perfo_example/config/providers/pokemon_provider.dart';
import 'package:perfo_example/pages/high_perfo.dart';
import 'package:perfo_example/pages/home.dart';
import 'package:perfo_example/pages/low_perfo.dart';
import 'package:perfo_example/pages/network_example.dart';
import 'package:perfo_example/pokemon/domain/use_case/pokemon/pokemon_use_case.dart';
import 'package:perfo_example/pokemon/infraestructure/driven_adapter/api/pokemon_api/pokemon_api.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

class PerfoExampleApp extends StatelessWidget {
  const PerfoExampleApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      routes: <GoRoute>[
        GoRoute(path: '/', builder: (context, state) => const HomePage()),
        GoRoute(
          path: '/low',
          builder: (context, state) => const LowPerfoPage(),
        ),
        GoRoute(
          path: '/high',
          builder: (context, state) => const HighPerfoPage(),
        ),
        GoRoute(
          path: '/network',
          builder: (context, state) => const NetworkExample(),
        ),
      ],
    );
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) =>
              PokemonProvider(pokemonUseCase: PokemonUseCase(PokemonApi())),
        ),
      ],
      child: MaterialApp.router(
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
        routerConfig: router,
      ),
    );
  }
}
