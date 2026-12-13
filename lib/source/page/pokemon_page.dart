import 'package:flutter/material.dart';
import 'package:sn_progress_dialog/sn_progress_dialog.dart';
import '../data/pokemon_model.dart';
import 'pokemon_detail_view.dart';

class PokemonPage extends StatefulWidget {
  const PokemonPage({super.key});

  @override
  State<PokemonPage> createState() => _PokemonPageState();
}

class _PokemonPageState extends State<PokemonPage> {
  // Sumber data lengkap Pokemon
  final List<PokemonModel> allPokemon = [
    PokemonModel(name: 'Bulbasaur', image: 'image/bulbasaur.png'),
    PokemonModel(name: 'Charmander', image: 'image/charmander.png'),
    PokemonModel(name: 'Eevee', image: 'image/eevee.png'),
    PokemonModel(name: 'Pikachu', image: 'image/pikachu.png'),
    PokemonModel(name: 'Snorlax', image: 'image/snorlax.png'),
    PokemonModel(name: 'Zubat', image: 'image/zubat.png'),
    PokemonModel(name: 'Squirtle', image: 'image/squirtle.png'),
    PokemonModel(name: 'Jigglypuff', image: 'image/jigglypuff.png'),
    PokemonModel(name: 'Meowth', image: 'image/meowth.png'),
    PokemonModel(name: 'Psyduck', image: 'image/psyduck.png'),
    PokemonModel(name: 'Gengar', image: 'image/gengar.png'),
    PokemonModel(name: 'Mewtwo', image: 'image/meowtwo.png'),
  ];

  // List yang ditampilkan ke UI
  List<PokemonModel> displayedPokemon = [];

  @override
  void initState() {
    super.initState();
    // Jalankan setelah frame pertama selesai dirender agar context tersedia
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadDataWithDialog();
    });
  }

  // Variasi 1: Load semua data dengan Progress Dialog
  Future<void> loadDataWithDialog() async {
    ProgressDialog pd = ProgressDialog(context: context);
    pd.show(
      max: 100,
      msg: 'Pokemon loading...',
    );

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;
    pd.close();

    setState(() {
      displayedPokemon = List.from(allPokemon);
    });
  }

  // Variasi 2: Tambah Pokemon satu per satu lewat FloatingActionButton
  void addNextPokemon() {
    if (displayedPokemon.length < allPokemon.length) {
      setState(() {
        displayedPokemon.add(allPokemon[displayedPokemon.length]);
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua karakter Pokemon sudah ditampilkan!'),
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Pokemon App'),
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: displayedPokemon.length,
        itemBuilder: (context, index) {
          final pokemon = displayedPokemon[index];

          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PokemonDetailView(pokemon: pokemon),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    padding: const EdgeInsets.only(right: 20),
                    child: Image.asset(
                      pokemon.image,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Text(
                    pokemon.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addNextPokemon,
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}