import 'package:flutter/material.dart';
import 'package:perfo_example/config/providers/pokemon_provider.dart';
import 'package:perfo_example/pokemon/domain/models/pokemon/pokemon.dart';
import 'package:provider/provider.dart';

class NetworkExample extends StatelessWidget {
  const NetworkExample({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final providerPokemons = Provider.of<PokemonProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Pokemon APP')),
      body: Center(
        child: Column(
          children: [
            Text(
              'Some Pokemons Names:',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            Image.network(
              'https://media.redadn.es/imagenes/dswii_90124.jpg',
              width: 150,
              height: 150,
            ),
            const SizedBox(height: 20),
            FutureBuilder<List<PokeDetail>>(
              future: providerPokemons.pokemonUseCase.getAllPokemons(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return Container(
                    decoration: const BoxDecoration(color: Colors.amber),
                    height: 350,
                    child: ListView.separated(
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 10),
                      itemCount: snapshot.data!.length,
                      itemBuilder: ((context, index) {
                        PokeDetail pokeDetail = snapshot.data![index];
                        return Text(
                          pokeDetail.name,
                          style: Theme.of(context).textTheme.headlineLarge,
                          textAlign: TextAlign.center,
                        );
                      }),
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Text('${snapshot.hasError}');
                }
                return const Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
